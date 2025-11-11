global function CustomBubbles_Init

global function IsRGBColourValid
global function IsHSVColourValid

global struct HSV
{
	float hue
	float saturation
	float value
}

global struct RGB
{
	float red
	float green
	float blue
}

void function CustomBubbles_Init()
{
	// needs persistence modding
	//AddCallback_OnRegisterCustomItems( RegisterCustomItems )
}

//void function RegisterCustomItems()
//{
//
//	foreach ( itemRef in GetAllItemRefsOfType( eItemTypes.TITAN ) )
//	{
//		CreateGenericSubItemData( eItemTypes.TITAN_TITANFALL_PASSIVE, itemRef, "custom_bubble", 500 )
//	}
//}

// colour components here are 0-255 not 0-1
bool function IsRGBColourValid( RGB colour )
{
	// convert to hsv
	HSV hsvColour = RGB2HSV( colour )

	return IsHSVColourValid( hsvColour )
}

bool function IsHSVColourValid( HSV colour )
{
	// since bubbles are additive, lower brightness = more transparent
	// if we let users pick anything, they will make their bubble invisible
	if ( colour.value < 100 * GetConVarInt( "spn_bubble_min_brightness" ) )
		return false
	
	// maybe some other checks here at some point
	
	return true
}

HSV function RGB2HSV( RGB colour )
{
	HSV result

	float red = colour.red / 255.0
	float green = colour.green / 255.0
	float blue = colour.blue / 255.0

	float cmax = max( red, max( green, blue ) ) 
	float cmin = min( red, min( green, blue ) )
	float diff = cmax - cmin;

	if ( cmax == cmin )
		result.hue = 0;
	else if ( cmax == red )
		result.hue = ( 60 * ( ( green - blue ) / diff ) + 360 ) % 360
	else if ( cmax == green )
		result.hue = ( 60 * ( ( blue - red ) / diff ) + 120 ) % 360
	else if ( cmax == blue )
		result.hue = ( 60 * ( ( red - green ) / diff ) + 240 ) % 360

	if ( cmax == 0 )
		result.saturation = 0
	else
		result.saturation = ( diff / cmax ) * 100

	result.value = cmax * 100

	return result
}
