-- Monitor configuration
hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = "auto"
})

hl.monitor({
	output = "eDP-1",
	position = "0x0",
	-- mode = "2880x1800@120",
	-- scale = 1.5,
	mode = "1920x1200@120",
	scale = 1,
	bitdepth = 10,
	-- cm = "hdr",
	cm = "dcip3",
	-- cm = "wide",
	-- cm = "srgb",
	-- icc = "/home/alkinoos/color/TPLCD_8AC1_Native.icm",
	-- icc = "/home/alkinoos/color/TPLCD_8AC1_Native_HDR.icm",
	-- icc = "/home/alkinoos/color/TPLCD_8AC1_sRGB.icm",
	-- icc = "/home/alkinoos/color/TPLCD_8AC1_Default.icm",
	-- icc = "/home/alkinoos/color/TPLCD_8AC1_DisplayP3.icm",
	-- icc = "/home/alkinoos/color/TPLCD_8AC1_REC709.icm",
	-- icc = "/home/alkinoos/color/TPLCD_8AC1_DCIP3.icm",
	-- icc = "/home/alkinoos/color/TPLCD_8AC1_AdobeRGB.icm",
	sdrbrightness = 1.0,
	sdrsaturation = 1.2,
	sdr_eotf = "srgb",
	supports_wide_color = 1,
	supports_hdr = 1,
	sdr_min_luminance = 0.0005,
	sdr_max_luminance = 500,
	min_luminance = 0,
	max_luminance = 1000,
	max_avg_luminance = 400,
})

hl.monitor({
	output = "HDMI-A-1",
	mode = "1920x1080",
	-- position = "auto-left",
	position = "auto-right",
	scale = 1,
	-- supports_wide_color = -1,
})
