{
	"patcher" : 	{
		"fileversion" : 1,
		"appversion" : 		{
			"major" : 9,
			"minor" : 0,
			"revision" : 9,
			"architecture" : "x64",
			"modernui" : 1
		}
,
		"classnamespace" : "box",
		"rect" : [ 34.0, 100.0, 1660.0, 983.0 ],
		"gridsize" : [ 15.0, 15.0 ],
		"boxes" : [ 			{
				"box" : 				{
					"id" : "obj-33",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 478.666680932044983, 588.666684210300446, 132.666670620441437, 22.0 ],
					"text" : "avarge of peaks / 60"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-30",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 2,
					"outlettype" : [ "int", "int" ],
					"patching_rect" : [ 478.666680932044983, 540.000016093254089, 61.0, 22.0 ],
					"text" : "maximum"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-62",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 2,
					"outlettype" : [ "bang", "" ],
					"patching_rect" : [ 429.230810165405273, 890.769315719604492, 34.0, 22.0 ],
					"text" : "sel 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-61",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 380.000036239624023, 830.769309997558594, 50.0, 22.0 ],
					"text" : "1."
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-59",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 78.461545944213867, 758.461610794067383, 81.0, 22.0 ],
					"text" : "getcolumn $1"
				}

			}
, 			{
				"box" : 				{
					"columns" : 16,
					"id" : "obj-56",
					"maxclass" : "matrixctrl",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "list", "list" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 56.92308235168457, 789.230844497680664, 389.230806350708008, 30.769233703613281 ],
					"rows" : 1
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-55",
					"maxclass" : "newobj",
					"numinlets" : 4,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"patching_rect" : [ 78.857146382331848, 677.807755470275879, 50.5, 22.0 ],
					"text" : "tempo"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-54",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 404.406789302825928, 1459.677429795265198, 35.0, 22.0 ],
					"text" : "open"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-52",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 359.245498657226562, 1459.677429795265198, 31.0, 22.0 ],
					"text" : "plug"
				}

			}
, 			{
				"box" : 				{
					"autosave" : 1,
					"bgmode" : 0,
					"border" : 0,
					"clickthrough" : 0,
					"id" : "obj-50",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 8,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "signal", "signal", "", "list", "int", "", "", "" ],
					"patching_rect" : [ 260.372749328613281, 1496.774204254150391, 92.5, 22.0 ],
					"save" : [ "#N", "vst~", "loaduniqueid", 0, ";" ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_invisible" : 1,
							"parameter_longname" : "vst~",
							"parameter_modmode" : 0,
							"parameter_shortname" : "vst~",
							"parameter_type" : 3
						}

					}
,
					"saved_object_attributes" : 					{
						"parameter_enable" : 1,
						"parameter_mappable" : 0
					}
,
					"snapshot" : 					{
						"filetype" : "C74Snapshot",
						"version" : 2,
						"minorversion" : 0,
						"name" : "snapshotlist",
						"origin" : "vst~",
						"type" : "list",
						"subtype" : "Undefined",
						"embed" : 1,
						"snapshot" : 						{
							"pluginname" : "ValhallaSupermassive.component",
							"plugindisplayname" : "ValhallaSupermassive",
							"pluginsavedname" : "",
							"pluginsaveduniqueid" : 0,
							"version" : 1,
							"isbank" : 0,
							"isbase64" : 1,
							"blob" : "964.hAGaoMGcv.C1AHv.DTfAGfPBJrvDTTgEWvUag4VclE1XzUmbkIGUjEFcgwUYrUVak4Fcs3VXsU1UyUmXzkGbkckckI2bo8laTQWdvU1WP7fZ0MVYPwVcmklaSQWXzUFUtEVakIwaDklaOAAm..............fD....v7C.......PL9.H......HiORlTI....y7C........M.........TyO.B......17C.......vM.........fyO.B......4........XvG+.H.....F.hOLNC+..fAg7C......XfH8nhpqB..FLB.......fAj........XPI........FXB.....RyPCNDQTwDkLQ+.DQASUI4Fb0QWzOHgUOUGcvUGcRLWSgMGD.HQX0YFdOEg.0X0PxDBKB...77CdswFH1Ulbyk1at0iHw3BLh.RYtM1ajklam0iHUQkQsfiH+3CH7XUXrgVXrwVXSUGbkIWagM2boYWYf.Ga0cVZtYUYxMWZu4VOhDiKv3BLh.BbxU1bkQmSg0VY8HxPgI2a0MWYrIBHMkFd8HBLtTiHfPTYrEVdSkmai0iHv3xM0HBHDUFagkmSuQWY8HBLtPSN0jSN4jSNwfSNybiM3LiHfPTYrEVde0zb8HBLtTiMzjSN4jSN2XSL0fSLzHiHfPTYrEVdWElbv0iHv3xL2.SN4jSN4DCN4LyM1fyLh.xPrUVXx0iHw3BLh.hQkUFYhE1Xq0iHv3hL3PSN4jSN4XCMxLyMxDyLh.BQk41boQWd8HBLtLSN0jSN4jSN2fSMzHyLxfiHfbUZjQGZ8HRLt.iHfvza2MTcz0iHv3BLzLSN4jSN4jyM1DSM3DCMxHBHHk1YnMTcz0iHv3xLwHCLv.CLvXCMybyLvDiMh.RSuQlTgQWY8HBLtDyL3jSN4jSN3TiM4PCN3TiHfzzajQTYvQGZ8HBLtTCMxjSN4jCNxfyLyfiMxLiHfzzajUVOh.iKwXiM1XiM1bSL1LyL2HCLzHBHRU1bkImckQVL8HBLt.iHfHUYyUlb1UFYxziHv3BLh.hTkMWYxYWYjMSOh.iKvHBHRU1bkImckQFM8HBLt.iHfzVZ3wzaisVOh.iHfTWZWkFYzgVOhfiLvHBH0kFRkk1YnQWOhPyL0HxK9..VU4FcoQGakQF.H.PF.XB.q..N..D.HAPS.7E.jAPZAfP.MDvCADQ.TDfEAvQ.eDfIArR.sDfLCrF.......f.A..........F..................v.zA"
						}
,
						"snapshotlist" : 						{
							"current_snapshot" : 0,
							"entries" : [ 								{
									"filetype" : "C74Snapshot",
									"version" : 2,
									"minorversion" : 0,
									"name" : "ValhallaSupermassive",
									"origin" : "ValhallaSupermassive.component",
									"type" : "AudioUnit",
									"subtype" : "AudioEffect",
									"embed" : 0,
									"snapshot" : 									{
										"pluginname" : "ValhallaSupermassive.component",
										"plugindisplayname" : "ValhallaSupermassive",
										"pluginsavedname" : "",
										"pluginsaveduniqueid" : 0,
										"version" : 1,
										"isbank" : 0,
										"isbase64" : 1,
										"blob" : "964.hAGaoMGcv.C1AHv.DTfAGfPBJrvDTTgEWvUag4VclE1XzUmbkIGUjEFcgwUYrUVak4Fcs3VXsU1UyUmXzkGbkckckI2bo8laTQWdvU1WP7fZ0MVYPwVcmklaSQWXzUFUtEVakIwaDklaOAAm..............fD....v7C.......PL9.H......HiORlTI....y7C........M.........TyO.B......17C.......vM.........fyO.B......4........XvG+.H.....F.hOLNC+..fAg7C......XfH8nhpqB..FLB.......fAj........XPI........FXB.....RyPCNDQTwDkLQ+.DQASUI4Fb0QWzOHgUOUGcvUGcRLWSgMGD.HQX0YFdOEg.0X0PxDBKB...77CdswFH1Ulbyk1at0iHw3BLh.RYtM1ajklam0iHUQkQsfiH+3CH7XUXrgVXrwVXSUGbkIWagM2boYWYf.Ga0cVZtYUYxMWZu4VOhDiKv3BLh.BbxU1bkQmSg0VY8HxPgI2a0MWYrIBHMkFd8HBLtTiHfPTYrEVdSkmai0iHv3xM0HBHDUFagkmSuQWY8HBLtPSN0jSN4jSNwfSNybiM3LiHfPTYrEVde0zb8HBLtTiMzjSN4jSN2XSL0fSLzHiHfPTYrEVdWElbv0iHv3xL2.SN4jSN4DCN4LyM1fyLh.xPrUVXx0iHw3BLh.hQkUFYhE1Xq0iHv3hL3PSN4jSN4XCMxLyMxDyLh.BQk41boQWd8HBLtLSN0jSN4jSN2fSMzHyLxfiHfbUZjQGZ8HRLt.iHfvza2MTcz0iHv3BLzLSN4jSN4jyM1DSM3DCMxHBHHk1YnMTcz0iHv3xLwHCLv.CLvXCMybyLvDiMh.RSuQlTgQWY8HBLtDyL3jSN4jSN3TiM4PCN3TiHfzzajQTYvQGZ8HBLtTCMxjSN4jCNxfyLyfiMxLiHfzzajUVOh.iKwXiM1XiM1bSL1LyL2HCLzHBHRU1bkImckQVL8HBLt.iHfHUYyUlb1UFYxziHv3BLh.hTkMWYxYWYjMSOh.iKvHBHRU1bkImckQFM8HBLt.iHfzVZ3wzaisVOh.iHfTWZWkFYzgVOhfiLvHBH0kFRkk1YnQWOhPyL0HxK9..VU4FcoQGakQF.H.PF.XB.q..N..D.HAPS.7E.jAPZAfP.MDvCADQ.TDfEAvQ.eDfIArR.sDfLCrF.......f.A..........F..................v.zA"
									}
,
									"fileref" : 									{
										"name" : "ValhallaSupermassive",
										"filename" : "ValhallaSupermassive.maxsnap",
										"filepath" : "~/Documents/Max 9/Snapshots",
										"filepos" : -1,
										"snapshotfileid" : "c2a746d45fa2224a0ba7baa540574313"
									}

								}
 ]
						}

					}
,
					"text" : "vst~",
					"varname" : "vst~",
					"viewvisibility" : 0
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "obj-20",
					"maxclass" : "flonum",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 123.076934814453125, 896.923162460327148, 50.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"fontname" : "Arial",
					"fontsize" : 13.0,
					"id" : "obj-40",
					"linecount" : 2,
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 176.923093795776367, 889.230854034423828, 130.0, 40.0 ],
					"text" : "set list, scramble, and trigger output"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-42",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 123.076934814453125, 926.153934478759766, 52.0, 22.0 ],
					"text" : "-- $1 xx"
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"fontname" : "Arial",
					"fontsize" : 13.0,
					"id" : "obj-173",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 129.230781555175781, 863.077005386352539, 184.0, 25.0 ],
					"text" : "scramble and trigger output"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-48",
					"maxclass" : "button",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 100.000009536743164, 863.077005386352539, 24.0, 24.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-49",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 100.000009536743164, 976.92317008972168, 119.0, 22.0 ],
					"text" : "zl.scramble 60 65 67"
				}

			}
, 			{
				"box" : 				{
					"border" : 0,
					"filename" : "helpargs.js",
					"id" : "obj-4",
					"ignoreclick" : 1,
					"jsarguments" : [ "zl.scramble", 13 ],
					"maxclass" : "jsui",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 223.0, 968.0, 167.245498657226562, 39.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-35",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 100.000009536743164, 1010.769327163696289, 55.0, 22.0 ],
					"text" : "zl.slice 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-19",
					"maxclass" : "ezdac~",
					"numinlets" : 2,
					"numoutlets" : 0,
					"patching_rect" : [ 40.000003814697266, 1447.692445755004883, 128.571427345275879, 128.571427345275879 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-15",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 40.0, 602.30774974822998, 61.0, 61.0 ]
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"bubblepoint" : 0.0,
					"bubbleside" : 2,
					"id" : "obj-8",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 343.076955795288086, 1130.769338607788086, 97.0, 39.0 ],
					"text" : "Input raw MIDI"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-9",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"patcher" : 					{
						"fileversion" : 1,
						"appversion" : 						{
							"major" : 9,
							"minor" : 0,
							"revision" : 9,
							"architecture" : "x64",
							"modernui" : 1
						}
,
						"classnamespace" : "box",
						"rect" : [ 59.0, 103.0, 640.0, 480.0 ],
						"gridsize" : [ 15.0, 15.0 ],
						"boxes" : [ 							{
								"box" : 								{
									"bubble" : 1,
									"id" : "obj-11",
									"linecount" : 3,
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 180.0, 165.0, 190.0, 51.0 ],
									"text" : "convert the  pitch and velocity integers into properly formatted raw midi messages"
								}

							}
, 							{
								"box" : 								{
									"id" : "obj-3",
									"maxclass" : "comment",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 50.0, 306.0, 167.0, 20.0 ],
									"text" : "Who wants a MIDI massage?"
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-1",
									"index" : 1,
									"maxclass" : "outlet",
									"numinlets" : 1,
									"numoutlets" : 0,
									"patching_rect" : [ 50.0, 244.0, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-4",
									"maxclass" : "newobj",
									"numinlets" : 7,
									"numoutlets" : 2,
									"outlettype" : [ "int", "" ],
									"patching_rect" : [ 50.0, 179.0, 108.0, 23.0 ],
									"text" : "midiformat"
								}

							}
, 							{
								"box" : 								{
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-7",
									"maxclass" : "newobj",
									"numinlets" : 2,
									"numoutlets" : 1,
									"outlettype" : [ "" ],
									"patching_rect" : [ 50.0, 141.0, 118.0, 23.0 ],
									"text" : "join"
								}

							}
, 							{
								"box" : 								{
									"fontface" : 0,
									"fontname" : "Arial",
									"fontsize" : 13.0,
									"id" : "obj-8",
									"maxclass" : "newobj",
									"numinlets" : 3,
									"numoutlets" : 2,
									"outlettype" : [ "float", "float" ],
									"patching_rect" : [ 50.0, 100.0, 118.0, 23.0 ],
									"text" : "makenote 60 1000"
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-9",
									"index" : 1,
									"maxclass" : "inlet",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "int" ],
									"patching_rect" : [ 50.0, 40.0, 30.0, 30.0 ]
								}

							}
, 							{
								"box" : 								{
									"comment" : "",
									"id" : "obj-10",
									"index" : 2,
									"maxclass" : "inlet",
									"numinlets" : 0,
									"numoutlets" : 1,
									"outlettype" : [ "int" ],
									"patching_rect" : [ 99.5, 40.0, 30.0, 30.0 ]
								}

							}
 ],
						"lines" : [ 							{
								"patchline" : 								{
									"destination" : [ "obj-8", 1 ],
									"source" : [ "obj-10", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-1", 0 ],
									"source" : [ "obj-4", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-4", 0 ],
									"midpoints" : [ 59.5, 174.0, 59.5, 174.0 ],
									"source" : [ "obj-7", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-7", 1 ],
									"source" : [ "obj-8", 1 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-7", 0 ],
									"midpoints" : [ 59.5, 125.0, 59.5, 125.0 ],
									"source" : [ "obj-8", 0 ]
								}

							}
, 							{
								"patchline" : 								{
									"destination" : [ "obj-8", 0 ],
									"source" : [ "obj-9", 0 ]
								}

							}
 ]
					}
,
					"patching_rect" : [ 103.076932907104492, 1130.769338607788086, 98.0, 22.0 ],
					"text" : "p midimassage"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-12",
					"maxclass" : "kslider",
					"numinlets" : 2,
					"numoutlets" : 2,
					"outlettype" : [ "int", "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 103.076932907104492, 1066.153947830200195, 336.0, 53.0 ]
				}

			}
, 			{
				"box" : 				{
					"autosave" : 1,
					"bgmode" : 1,
					"border" : 0,
					"clickthrough" : 0,
					"enablehscroll" : 0,
					"enablevscroll" : 0,
					"id" : "obj-6",
					"lockeddragscroll" : 0,
					"lockedsize" : 0,
					"maxclass" : "newobj",
					"numinlets" : 3,
					"numoutlets" : 4,
					"offset" : [ 0.0, 0.0 ],
					"outlettype" : [ "signal", "signal", "", "" ],
					"patching_rect" : [ 96.923086166381836, 1190.769344329833984, 661.0, 196.0 ],
					"saved_attribute_attributes" : 					{
						"valueof" : 						{
							"parameter_invisible" : 1,
							"parameter_longname" : "amxd~",
							"parameter_modmode" : 0,
							"parameter_shortname" : "amxd~",
							"parameter_type" : 3
						}

					}
,
					"saved_object_attributes" : 					{
						"parameter_enable" : 1,
						"patchername" : "P_4L II.amxd",
						"patchername_fallback" : "~/Downloads/P_4L II v.1.0/P_4L II.amxd"
					}
,
					"snapshot" : 					{
						"filetype" : "C74Snapshot",
						"version" : 2,
						"minorversion" : 0,
						"name" : "snapshotlist",
						"origin" : "max~",
						"type" : "list",
						"subtype" : "Undefined",
						"embed" : 1,
						"snapshot" : 						{
							"name" : "P_4L II.amxd",
							"origname" : "~/Downloads/P_4L II v.1.0/P_4L II.amxd",
							"valuedictionary" : 							{
								"parameter_values" : 								{
									"ADSR Attack" : 0.0,
									"ADSR Decay" : 1.0,
									"ADSR Release" : 1.0,
									"ADSR Response" : 1.0,
									"ADSR Sustain" : 1.0,
									"Clock Chance" : 100.0,
									"Clock Free Rate" : 0.2,
									"Clock Mode" : 1.0,
									"Clock Sync Rate" : 23.0,
									"Detune" : 0.0,
									"Env Trigger Source" : 0.0,
									"FM Mod Amount" : 0.0,
									"FM Mod Source" : 0.0,
									"Filter Bypass" : 1.0,
									"Filter Drive" : 0.0,
									"Filter Mod Source" : 0.0,
									"Filter Resonance" : 0.0,
									"Filter Type" : 0.0,
									"Filter per voice variation" : 0.0,
									"Harm per voice variation" : 0.0,
									"Internal Env Bypass" : 0.0,
									"LFO 2 Curve" : 77.0,
									"LFO 2 Free Rate" : 6.501804585499966,
									"LFO 2 Mode" : 1.0,
									"LFO 2 Phase" : 0.0,
									"LFO 2 Skew" : 44.0,
									"LFO 2 Squareness" : 50.0,
									"LFO 2 Symmetry" : 0.0,
									"LFO 2 Sync" : 0.0,
									"LFO 2 Sync Rate" : 23.0,
									"LFO 2 Tilt" : 50.0,
									"LFO 2 Warp" : 0.0,
									"LFO 2 Width" : 50.0,
									"LFO Curve" : 50.0,
									"LFO Free Rate" : 6.501804585499966,
									"LFO Mode" : 0.0,
									"LFO Phase" : 0.0,
									"LFO Skew" : 50.0,
									"LFO Squareness" : 50.0,
									"LFO Symmetry" : 0.0,
									"LFO Sync" : 1.0,
									"LFO Sync Rate" : 15.0,
									"LFO Tilt" : 50.0,
									"LFO Warp" : 50.0,
									"LFO Width" : 50.0,
									"LPG Color" : 1.0,
									"LPG Decay" : 0.0,
									"Level Mod Source" : 0.0,
									"Master Volume" : -4.666666666666663,
									"Morph Mod Source" : 0.0,
									"Morph per voice variation" : 0.0,
									"Octave Shift" : 0.0,
									"Oscillator Mix" : 0.503937007874016,
									"RND Instability" : 13.0,
									"RND Mode" : 0.0,
									"RND Rate" : 4.349799086702483,
									"S&H Mode" : 1.0,
									"S&H Trigger Source" : 0.0,
									"Stereo Width" : 0.0,
									"Timber per voice variation" : 0.0,
									"Timbre Mod Source" : 0.0,
									"detune mode" : 0.0,
									"filter_cutoff_knob_value" : 0.59,
									"filter_mod_value" : 0.0,
									"harm_knob_value" : 0.25,
									"harm_mod_value" : 0.0,
									"morph_knob_value" : 0.5,
									"morph_mod_value" : -0.3,
									"timbre_knob_value" : 0.209999999999999,
									"timbre_mod_value" : 0.0,
									"filter_mod_target" : 0.0,
									"harm_mod_target" : 0.0,
									"keytrack_amount" : 100.0,
									"model_knob_value" : 3.25,
									"model_mod_target" : 0.0,
									"model_mod_value" : 0.0,
									"morph_mod_target" : 0.0,
									"timbre_mod_target" : 0.0,
									"vel_adsr_amount" : 100.0,
									"blob" : 									{
										"multi-value" : [ 0.040299241534765, 0.040299241534765, 0.040299241534765, 0.040299241534765, 0.040299241534765, 0.040299241534765, 0.040299241534765 ],
										"Filter_mod_map" : [ 0 ],
										"Harm_mod_map" : [ 0 ],
										"Model_mod_map" : [ 0 ],
										"Morph_mod_map" : [ 0 ],
										"Timbre_mod_map" : [ 0 ],
										"detune reset" : [ 0 ],
										"dict" : [ 											{
												"mod" : 2
											}
 ],
										"modulation patchbay" : [ 											{
												"data" : 												{
													"numins" : 7,
													"numouts" : 7,
													"connections" : [ 														{
															"in" : 6,
															"out" : 5,
															"gain" : 1.0
														}
, 														{
															"in" : 6,
															"out" : 6,
															"gain" : 0.495
														}
, 														{
															"in" : 4,
															"out" : 6,
															"gain" : 0.475
														}
, 														{
															"in" : 3,
															"out" : 4,
															"gain" : 1.0
														}
, 														{
															"in" : 4,
															"out" : 3,
															"gain" : 1.0
														}
 ]
												}

											}
 ],
										"pictctrl" : [ 0.0 ]
									}

								}

							}
,
							"active" : 1
						}
,
						"snapshotlist" : 						{
							"current_snapshot" : 0,
							"entries" : [ 								{
									"filetype" : "C74Snapshot",
									"version" : 2,
									"minorversion" : 0,
									"name" : "P_4L II.amxd",
									"origin" : "P_4L II.amxd",
									"type" : "amxd",
									"subtype" : "Undefined",
									"embed" : 0,
									"snapshot" : 									{
										"name" : "P_4L II.amxd",
										"origname" : "~/Downloads/P_4L II v.1.0/P_4L II.amxd",
										"valuedictionary" : 										{
											"parameter_values" : 											{
												"ADSR Attack" : 0.0,
												"ADSR Decay" : 1.0,
												"ADSR Release" : 1.0,
												"ADSR Response" : 1.0,
												"ADSR Sustain" : 1.0,
												"Clock Chance" : 100.0,
												"Clock Free Rate" : 0.2,
												"Clock Mode" : 1.0,
												"Clock Sync Rate" : 23.0,
												"Detune" : 0.0,
												"Env Trigger Source" : 0.0,
												"FM Mod Amount" : 0.0,
												"FM Mod Source" : 0.0,
												"Filter Bypass" : 1.0,
												"Filter Drive" : 0.0,
												"Filter Mod Source" : 0.0,
												"Filter Resonance" : 0.0,
												"Filter Type" : 0.0,
												"Filter per voice variation" : 0.0,
												"Harm per voice variation" : 0.0,
												"Internal Env Bypass" : 0.0,
												"LFO 2 Curve" : 77.0,
												"LFO 2 Free Rate" : 6.501804585499966,
												"LFO 2 Mode" : 1.0,
												"LFO 2 Phase" : 0.0,
												"LFO 2 Skew" : 44.0,
												"LFO 2 Squareness" : 50.0,
												"LFO 2 Symmetry" : 0.0,
												"LFO 2 Sync" : 0.0,
												"LFO 2 Sync Rate" : 23.0,
												"LFO 2 Tilt" : 50.0,
												"LFO 2 Warp" : 0.0,
												"LFO 2 Width" : 50.0,
												"LFO Curve" : 50.0,
												"LFO Free Rate" : 6.501804585499966,
												"LFO Mode" : 0.0,
												"LFO Phase" : 0.0,
												"LFO Skew" : 50.0,
												"LFO Squareness" : 50.0,
												"LFO Symmetry" : 0.0,
												"LFO Sync" : 1.0,
												"LFO Sync Rate" : 15.0,
												"LFO Tilt" : 50.0,
												"LFO Warp" : 50.0,
												"LFO Width" : 50.0,
												"LPG Color" : 1.0,
												"LPG Decay" : 0.0,
												"Level Mod Source" : 0.0,
												"Master Volume" : -4.666666666666663,
												"Morph Mod Source" : 0.0,
												"Morph per voice variation" : 0.0,
												"Octave Shift" : 0.0,
												"Oscillator Mix" : 0.503937007874016,
												"RND Instability" : 13.0,
												"RND Mode" : 0.0,
												"RND Rate" : 4.349799086702483,
												"S&H Mode" : 1.0,
												"S&H Trigger Source" : 0.0,
												"Stereo Width" : 0.0,
												"Timber per voice variation" : 0.0,
												"Timbre Mod Source" : 0.0,
												"detune mode" : 0.0,
												"filter_cutoff_knob_value" : 0.59,
												"filter_mod_value" : 0.0,
												"harm_knob_value" : 0.25,
												"harm_mod_value" : 0.0,
												"morph_knob_value" : 0.5,
												"morph_mod_value" : -0.3,
												"timbre_knob_value" : 0.209999999999999,
												"timbre_mod_value" : 0.0,
												"filter_mod_target" : 0.0,
												"harm_mod_target" : 0.0,
												"keytrack_amount" : 100.0,
												"model_knob_value" : 3.25,
												"model_mod_target" : 0.0,
												"model_mod_value" : 0.0,
												"morph_mod_target" : 0.0,
												"timbre_mod_target" : 0.0,
												"vel_adsr_amount" : 100.0,
												"blob" : 												{
													"multi-value" : [ 0.040299241534765, 0.040299241534765, 0.040299241534765, 0.040299241534765, 0.040299241534765, 0.040299241534765, 0.040299241534765 ],
													"Filter_mod_map" : [ 0 ],
													"Harm_mod_map" : [ 0 ],
													"Model_mod_map" : [ 0 ],
													"Morph_mod_map" : [ 0 ],
													"Timbre_mod_map" : [ 0 ],
													"detune reset" : [ 0 ],
													"dict" : [ 														{
															"mod" : 2
														}
 ],
													"modulation patchbay" : [ 														{
															"data" : 															{
																"numins" : 7,
																"numouts" : 7,
																"connections" : [ 																	{
																		"in" : 6,
																		"out" : 5,
																		"gain" : 1.0
																	}
, 																	{
																		"in" : 6,
																		"out" : 6,
																		"gain" : 0.495
																	}
, 																	{
																		"in" : 4,
																		"out" : 6,
																		"gain" : 0.475
																	}
, 																	{
																		"in" : 3,
																		"out" : 4,
																		"gain" : 1.0
																	}
, 																	{
																		"in" : 4,
																		"out" : 3,
																		"gain" : 1.0
																	}
 ]
															}

														}
 ],
													"pictctrl" : [ 0.0 ]
												}

											}

										}
,
										"active" : 1
									}
,
									"fileref" : 									{
										"name" : "P_4L II.amxd",
										"filename" : "P_4L II.amxd.maxsnap",
										"filepath" : "~/Documents/Max 9/Snapshots",
										"filepos" : -1,
										"snapshotfileid" : "c61c5453d3c77fa893a63ee88786e6b7"
									}

								}
 ]
						}

					}
,
					"text" : "amxd~ \"/Users/bagusandreaarvak/Downloads/P_4L II v.1.0/P_4L II.amxd\"",
					"varname" : "amxd~",
					"viewvisibility" : 1
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"fontname" : "Arial",
					"fontsize" : 13.0,
					"id" : "obj-11",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 217.094019293785095, 226.49572879076004, 181.0, 25.0 ],
					"text" : "bang to trigger calculation"
				}

			}
, 			{
				"box" : 				{
					"fontname" : "Arial",
					"fontsize" : 13.0,
					"id" : "obj-24",
					"maxclass" : "number",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 200.000002026557922, 264.957267642021179, 54.0, 23.0 ],
					"triscale" : 0.9
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-26",
					"maxclass" : "button",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 180.341882169246674, 226.49572879076004, 20.0, 20.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontname" : "Arial",
					"fontsize" : 13.0,
					"id" : "obj-27",
					"maxclass" : "number",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 146.153847634792328, 347.863251388072968, 54.0, 23.0 ],
					"triscale" : 0.9
				}

			}
, 			{
				"box" : 				{
					"fontname" : "Arial",
					"fontsize" : 13.0,
					"id" : "obj-28",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 146.153847634792328, 307.692310810089111, 50.0, 23.0 ],
					"text" : "* 100.1"
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"fontname" : "Arial",
					"fontsize" : 13.0,
					"id" : "obj-43",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 207.69230979681015, 187.179489076137543, 231.0, 25.0 ],
					"text" : "Set left operand and trigger output"
				}

			}
, 			{
				"box" : 				{
					"bubble" : 1,
					"fontname" : "Arial",
					"fontsize" : 13.0,
					"id" : "obj-44",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 260.683763325214386, 264.957267642021179, 193.0, 25.0 ],
					"text" : "Set right operand, no output"
				}

			}
, 			{
				"box" : 				{
					"border" : 0,
					"filename" : "helpargs.js",
					"id" : "obj-5",
					"ignoreclick" : 1,
					"jsarguments" : [ "*" ],
					"maxclass" : "jsui",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 224.0, 306.0, 144.404510498046875, 39.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-23",
					"maxclass" : "number",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 264.957267642021179, 66.666667342185974, 50.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-18",
					"maxclass" : "button",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 212.820514976978302, 48.717949211597443, 24.0, 24.0 ]
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "obj-10",
					"maxclass" : "flonum",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 241.025643467903137, 151.28205281496048, 50.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-3",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"patching_rect" : [ 241.025643467903137, 100.000001013278961, 29.5, 22.0 ],
					"text" : "* 5"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-37",
					"maxclass" : "ezdac~",
					"numinlets" : 2,
					"numoutlets" : 0,
					"patching_rect" : [ 534.615435600280762, 215.384635925292969, 45.0, 45.0 ]
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "obj-34",
					"maxclass" : "flonum",
					"maximum" : 1.0,
					"minimum" : 0.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 630.769290924072266, 102.30770206451416, 50.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-31",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 535.384666442871094, 153.846168518066406, 29.5, 22.0 ],
					"text" : "*~"
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "obj-21",
					"maxclass" : "flonum",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 535.384666442871094, 59.230774879455566, 127.325576841831207, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-17",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "signal" ],
					"patching_rect" : [ 535.384666442871094, 102.30770206451416, 43.0, 22.0 ],
					"text" : "cycle~"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-16",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 458.119662761688232, 65.811966478824615, 24.0, 24.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-14",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"patching_rect" : [ 458.119662761688232, 121.367522597312927, 56.0, 22.0 ],
					"text" : "metro 50"
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "obj-7",
					"maxclass" : "flonum",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 243.333340585231781, 492.666681349277496, 96.857147186994553, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-2",
					"linecount" : 2,
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 458.119662761688232, 171.794873535633087, 50.0, 35.0 ],
					"text" : "-0.000522"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-22",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 243.333340585231781, 452.666680157184601, 62.0, 22.0 ],
					"text" : "route /ecg"
				}

			}
, 			{
				"box" : 				{
					"id" : "obj-1",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 243.333340585231781, 397.333345174789429, 97.0, 22.0 ],
					"text" : "udpreceive 5005"
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "obj-22", 0 ],
					"source" : [ "obj-1", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-9", 1 ],
					"midpoints" : [ 429.576932907104492, 1123.505317687988281, 191.576932907104492, 1123.505317687988281 ],
					"source" : [ "obj-12", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-9", 0 ],
					"source" : [ "obj-12", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-2", 0 ],
					"source" : [ "obj-14", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-19", 0 ],
					"order" : 1,
					"source" : [ "obj-15", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-55", 0 ],
					"order" : 0,
					"source" : [ "obj-15", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-14", 0 ],
					"source" : [ "obj-16", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-31", 0 ],
					"source" : [ "obj-17", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-3", 0 ],
					"source" : [ "obj-18", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-42", 0 ],
					"source" : [ "obj-20", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-17", 0 ],
					"source" : [ "obj-21", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-7", 0 ],
					"source" : [ "obj-22", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-3", 1 ],
					"source" : [ "obj-23", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-28", 1 ],
					"source" : [ "obj-24", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-28", 0 ],
					"source" : [ "obj-26", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-27", 0 ],
					"source" : [ "obj-28", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-10", 0 ],
					"source" : [ "obj-3", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-37", 1 ],
					"order" : 0,
					"source" : [ "obj-31", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-37", 0 ],
					"order" : 1,
					"source" : [ "obj-31", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-31", 1 ],
					"source" : [ "obj-34", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-12", 0 ],
					"source" : [ "obj-35", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-49", 0 ],
					"source" : [ "obj-42", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-49", 0 ],
					"source" : [ "obj-48", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-35", 0 ],
					"source" : [ "obj-49", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-19", 1 ],
					"source" : [ "obj-50", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-19", 0 ],
					"source" : [ "obj-50", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-50", 0 ],
					"source" : [ "obj-52", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-50", 0 ],
					"source" : [ "obj-54", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-59", 0 ],
					"source" : [ "obj-55", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-61", 1 ],
					"order" : 1,
					"source" : [ "obj-56", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-62", 0 ],
					"order" : 0,
					"source" : [ "obj-56", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-56", 0 ],
					"source" : [ "obj-59", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-19", 1 ],
					"order" : 1,
					"source" : [ "obj-6", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-19", 0 ],
					"order" : 1,
					"source" : [ "obj-6", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-50", 1 ],
					"order" : 0,
					"source" : [ "obj-6", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-50", 1 ],
					"order" : 0,
					"source" : [ "obj-6", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-49", 0 ],
					"source" : [ "obj-62", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-55", 1 ],
					"source" : [ "obj-7", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "obj-6", 2 ],
					"source" : [ "obj-9", 0 ]
				}

			}
 ],
		"parameters" : 		{
			"obj-50" : [ "vst~", "vst~", 0 ],
			"obj-6" : [ "amxd~", "amxd~", 0 ],
			"inherited_shortname" : 1
		}
,
		"dependency_cache" : [ 			{
				"name" : "P_4L II.amxd",
				"bootpath" : "~/Downloads/P_4L II v.1.0",
				"patcherrelativepath" : "../../Downloads/P_4L II v.1.0",
				"type" : "amxd",
				"implicit" : 1
			}
, 			{
				"name" : "P_4L II.amxd.maxsnap",
				"bootpath" : "~/Documents/Max 9/Snapshots",
				"patcherrelativepath" : "../../Documents/Max 9/Snapshots",
				"type" : "mx@s",
				"implicit" : 1
			}
, 			{
				"name" : "ValhallaSupermassive.maxsnap",
				"bootpath" : "~/Documents/Max 9/Snapshots",
				"patcherrelativepath" : "../../Documents/Max 9/Snapshots",
				"type" : "mx@s",
				"implicit" : 1
			}
, 			{
				"name" : "dual_knob_mgraphics.js",
				"type" : "TEXT",
				"implicit" : 1
			}
, 			{
				"name" : "fifths_and_oct_desc.txt",
				"type" : "TEXT",
				"implicit" : 1
			}
, 			{
				"name" : "fifths_and_octaves.txt",
				"type" : "TEXT",
				"implicit" : 1
			}
, 			{
				"name" : "floor.mxo",
				"type" : "iLaX"
			}
, 			{
				"name" : "go.chance.gendsp",
				"type" : "gDSP",
				"implicit" : 1
			}
, 			{
				"name" : "go.ramp2trig.gendsp",
				"type" : "gDSP",
				"implicit" : 1
			}
, 			{
				"name" : "go.unit.arc.gendsp",
				"type" : "gDSP",
				"implicit" : 1
			}
, 			{
				"name" : "go.unit.cubic.gendsp",
				"type" : "gDSP",
				"implicit" : 1
			}
, 			{
				"name" : "go.unit.lfo.gendsp",
				"type" : "gDSP",
				"implicit" : 1
			}
, 			{
				"name" : "go.unit.sine.gendsp",
				"type" : "gDSP",
				"implicit" : 1
			}
, 			{
				"name" : "go.unit.trapezoid.gendsp",
				"type" : "gDSP",
				"implicit" : 1
			}
, 			{
				"name" : "go.unit.triangle.gendsp",
				"type" : "gDSP",
				"implicit" : 1
			}
, 			{
				"name" : "helpargs.js",
				"bootpath" : "C74:/help/resources",
				"type" : "TEXT",
				"implicit" : 1
			}
, 			{
				"name" : "unstable_phasor.gendsp",
				"type" : "gDSP",
				"implicit" : 1
			}
, 			{
				"name" : "vb.mi.plts~.mxo",
				"type" : "iLaX"
			}
 ],
		"autosave" : 0
	}

}
