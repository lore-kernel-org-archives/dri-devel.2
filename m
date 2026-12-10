Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CE6606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=TwHA7Q3r;
	dkim=pass (1024-bit key, unprotected) header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=gZ/ogyNs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AFE7210E2B4;
	Thu, 10 Dec 2026 12:11:32 +0000 (UTC)
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com
 [185.132.180.163])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 967DE10E2B4;
 Thu, 10 Dec 2026 12:11:21 +0000 (UTC)
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
 by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BA5OgaL3555233; Thu, 10 Dec 2026 12:11:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 dk201812; bh=G975v4Wmw3D7FmhIhGBrtmrLnZ6jrJY1FOIlt/3vIjI=; b=TwH
 A7Q3rPN7BV3ekvgpprvPh1KP8t7YhZFV8iPyhFFZso1BjKIqVNBhTKJhLeEQ8wrO
 cVdJgWxtEFR6GNkoy7qB4wXBRzL8VuB7Nju1XxhLgR8pBko0R4rSrbVn0fzMfcqD
 Gfp3wQWFrYZAGdmXn4qNfy1ds+jlpA7LmbbBpKeiTvix7zXRJQ61z2ZzuD88Ss0R
 +cQFNIiDCqAb2/GxanIdrsfHLLbBnTmL9wTQhenDBccGm2PqQfKkM9KB81VoKt9f
 +oB3FDn7J+CsBt44EyAcDFOshgH70bI4a4dZl7qeOCGzK78jrJBZMdxU1FNgA84M
 hub4HjbigieD3nYqKvg==
Received: from lo3p265cu004.outbound.protection.outlook.com
 (mail-uksouthazon11020120.outbound.protection.outlook.com [52.101.196.120])
 by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ffjfq0-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT
 key_exchange=secp256r1); Thu, 10 Dec 2026 12:11:16 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QPMXAX83FMpNGaVd5SCDuGkEnVphmixe15oF+bBAK00CEKvC6Hv7X9lhg8UzBMqqb693nDemDI8gx8Nw60wDT4cbC4W2uYfK+BRozjFBQg43E/I3xk7f7XZSiMK+qEa4APD+r5kG7tifpR05C2tn19uS81RAs05adVWmAdwur53QzJB4Vy0vInrZPGhDy63ExkSKNuk040YZrl0oG2uEcSgvRhdhi0QER+la66j2cOrjo9GzkRiKBWJjkl0epyORBSzOQr5sgVTYl4sqOmwm1NVGJR9fAkK1BM1VRhMicGGCWW4FYcFCjUj3RhXIuXgCbiQacP1J9aBGpIjn+vyLPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G975v4Wmw3D7FmhIhGBrtmrLnZ6jrJY1FOIlt/3vIjI=;
 b=pYuYfeByxXpYjFP4/2AulMm8RYeKQdZTuUacTJmh1AiUoueDwhJyM9dkGjgizn7CXr6YpdFnPHJGwIz/pgFn+VYZPLdiH9JNycmhv65suoa1GjVFgTM28IjK0UFCp3wbyA7ckF3eR62HUoiT+K3l9jXo0nwXMvxuJIfcTx3QxCKLXZKwRn6IvRf3Fam+qhMIci9nKOUOyYDSZlMewna9dnD7DIylLtkLdr+Jdhn1uSJJzPfyq731iAfYCRymWH208weS8SeD2YdpJNDAysqlgOJgfQP7WCzF4TcZixcsbSRDmUwcydj5QZaQU4ipLQLrNsOo2fk3mOr+DYxHQCRkQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=imgtec.com; dmarc=pass action=none header.from=imgtec.com;
 dkim=pass header.d=imgtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=IMGTecCRM.onmicrosoft.com; s=selector2-IMGTecCRM-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G975v4Wmw3D7FmhIhGBrtmrLnZ6jrJY1FOIlt/3vIjI=;
 b=gZ/ogyNsXLm06l37LNfO2GdeuiKdeEl6TFgGT4I/A/pLkwwwxxhvXCtBm6rnOPVrFlqwUCNBYV59Krd7bz6a0X/yY3by+kiq4GRpy7KkxaxoT75J6J7dNEx3YbXJYksa9HnnexQR4cUkddVdySwXc37PgBn5d14nLbOfPy6L2Sw=
Received: from LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:2ee::7)
 by LOYP265MB1920.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:e2::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 12:11:13 +0000
Received: from LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
 ([fe80::3ee9:8c49:ba94:4237]) by LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
 ([fe80::3ee9:8c49:ba94:4237%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 12:11:13 +0000
From: Alessio Belle <Alessio.Belle@imgtec.com>
To: "ville.syrjala@linux.intel.com" <ville.syrjala@linux.intel.com>
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "imagination@lists.freedesktop.org" <imagination@lists.freedesktop.org>,
 Luigi Santivetti <Luigi.Santivetti@imgtec.com>
Subject: Re: [PATCH v4 13/20] drm/imagination: Include io-64-nonatomic-lo-hi.h
Thread-Topic: [PATCH v4 13/20] drm/imagination: Include io-64-nonatomic-lo-hi.h
Thread-Index: AQHdiJ+Mz9EmlDp6OkOiptZNQTSFgQ==
Date: Thu, 10 Dec 2026 12:11:13 +0000
Message-ID: <319fbfced7eabb9b529664284c006a1396ba0b37.camel@imgtec.com>
References: <20261118214518.29317-1-ville.syrjala@linux.intel.com>
 <20261118214518.29317-14-ville.syrjala@linux.intel.com>
In-Reply-To: <20261118214518.29317-14-ville.syrjala@linux.intel.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=imgtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LO0P265MB7076:EE_|LOYP265MB1920:EE_
x-ms-office365-filtering-correlation-id: 37776999-4ebb-465d-0bb2-08df56b6af18
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|56012099006|4143699003|22082099003|18002099003|10067099003|261026121527099003|261022115727099003|261021121427099003|261102123227099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info: rRp8iD3uxUa/NDfRS1smwzOXZXUnKq4dgLmrRqoz+NvhkDWXqSl21Q0g7UbuUxsI8uXiXHErxCCe0KzxAmImA/aB8SVUe6upALvLR+yYukC1alkMVjbaeKEy/zyqu356ik2qCZ0U+x6l+wZOozgHh+Esg1HrKIzdarm31jnEH/36gCzk1gRi9mag1ODDNy954yo32wd23OmJ1PZqTsDWNGqQhpc+e8BKH1XO55IbpQJB6saSDIok1pZ6ZFSYjAyH9jNzAM+UfHxEFeF9ps2SH1C46I7J/0D93sZOKOZMue2r7zc4RA8xh0u/4FwiLXw6zsOlTeM1dWH73D4z5rs4MD4k7R+sKLJ2d6dwAs8h7LP91NGb7kg00KSP3qOoLgA2ouGup7aY6uGdFSrj/JRZSprXc2eRUOeI4/VkKVDB1MX9sHo2lunIYY1XsOBNlt0fCBJZmMW13GUBdTPC7kTXlO6PT3ipwFZ6xpxqkpdytHvLavMXA0/3rMFVEUjuDk0aCTCJWGGhGm0PPCyplkKdPGJk73JmrVthD7mLMFPeHgVFP9JrdRiFmvd+tEA+bV6prlTdQuA8y6qDBRonJwQF2q4shzRRHSbAdS0rsxkedJiRiZ6Yvj8sk0mLQz0TVsahT/oP3NDCU4cIVZU+Yvv/LFjhm8MBLYToJgyWobI4l+RGcJUiimArmpljeGgNPyoASFRiyQc+ClbRhuUQW4pe2Q==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(4143699003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261022115727099003)(261021121427099003)(261102123227099003)(261009223027099003)(38070700021);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bEx3S0lYbEZUekpTdGlKNDRJWnlodlB3ZTZLdmt2MS9HbUNNWTBna3FrWTJa?=
 =?utf-8?B?ZnF5R2xGUTd0TldTS1d6cUVSMjdqV015VXBpVVcyUWpyUFFRaEFqS1JTZlhM?=
 =?utf-8?B?a2F5Z1pEMC8zY2RReTlOdHhnWXNQT3NBU2NITUZ0TWdYNFN4T1k0MHc4cHZE?=
 =?utf-8?B?cTVFYXpUVXZINFhwbmZ4dzljbEhhQXA1cy8xc1BGZytjWUE4cE5DNDZXUzlS?=
 =?utf-8?B?Ny9TSkp5SDZod0dGcDFSZm1YYzgrb2FyNXZrYlRydWxHZHMwWS96TmdPS0t5?=
 =?utf-8?B?Z2VCUVRyczN6QUE1cDFrT3VBd3pYVjM3REt5ZFZ1NVdpTmh4bm81NUs3bjM4?=
 =?utf-8?B?em1NczhuYTBhR0pabCtyaGp4NTFEUXVHN2dtVmpZT3dlb21KUmRuR2ZpL2c2?=
 =?utf-8?B?YnErQ25QTVlucmZoUnJ0bHFZc1hxaDY0akt1N3QzamtKQVJ6aWRiRTlRamxk?=
 =?utf-8?B?K2RnR0JkMmFVN3NGcnVzdXhNZk9DL0Y5dXR0RVVRblJqd1dRK2VDNCtMdHNX?=
 =?utf-8?B?OTFJSmhSc2QwNjlnQU1xdHp3eHJDZ213Nkk4dGJ6QzBTdHZNMWo2YlZrbjBG?=
 =?utf-8?B?L3RYVzdsbncrZU8vc0tZbnN5ZkhHb1lPbWtxRThxZG1BcEtOMEtpQ2tjWXBC?=
 =?utf-8?B?WDFPTHNWSHFmZ1c3K3YvcHZQcit5ZjRTOGNPajlURzBZYy9CKzBmckM5K2Qy?=
 =?utf-8?B?MVpjMHc3ckJ2VDlYdXRxZ0JDZlJCaGU0MUNMVU1hV1JST2g2endlWHlBRS82?=
 =?utf-8?B?S2trSGRlcVJQM1BXcld3R2VXZEdCSzl1N2szSlJYVU9HMDgzenp1WEtFYzNL?=
 =?utf-8?B?SWU1VGVLbm1kMEl2R0t1cmpMbWV0K1Vib1pWdXdraUkwR0dNQmp4MGEzc2s3?=
 =?utf-8?B?NkNpWmszR2JjOUIxYjlYcEhEbUhZdGdDU210dmtaMnlMdVplNjJlTnhtRkll?=
 =?utf-8?B?RUhLZ2xxZ0NmYnBRNUpHU1BxTHZBWUN0U1lvV2ZMMXppblhBZGlnMFV4Nmd4?=
 =?utf-8?B?eDlOR2tNcEU2cHh5UXJPWldhOVlDaENVZGpBcnJDVnNYL29pQzFSTHFRclR3?=
 =?utf-8?B?NEczMC84aVpIWTJja0tDWVMrUHRtRzdwK1RORGgyQm0vcCtUbkw2TUZHb3hF?=
 =?utf-8?B?SC9ld2NQUyt3V2Y3eCtkekFBelNpQlZXYWYxWkExSDlwdFZRTHhMdFJEYmpN?=
 =?utf-8?B?NFA0YmVEZWFXdEdmVkszdjk5ZUdIeTR1WCthM01ReFM3R3dsd3NKbnlFSENP?=
 =?utf-8?B?cm5YUi9SUnNDNjRGNDgzc3U4Sk9MM2NCOWRxbUE1S2hadjhkb0ZzOEtSckR0?=
 =?utf-8?B?ZUhFR1ZsZDBjWjFEaGJUSFptc0ZTWkl6N3BBUG1Nc1BvdTByZDNnMlJRL2RZ?=
 =?utf-8?B?UkMvdjhOTFEzSVNNV0k4ZVhzaG5LNCtLL0VRb2NSNXBKZzMvcUJ2Uk5yZlp3?=
 =?utf-8?B?OG9Fc2RxdDBXZjhxQkdWeHVQY2VZNVV1bDRWN0VuQkI0T1hyR3BRRkVMZWww?=
 =?utf-8?B?VkJIQ2hIQzNzUFVXRXBoOW84UnZob3ltdzRoandHbmRGOWV5akVWU2k4cHE3?=
 =?utf-8?B?RGN0KzY0OXUwaS94dUlCelpCSGoxZ21tOG0zSDdKSWtZNFV5cWR4bDJGa0Ez?=
 =?utf-8?B?Yld6S1AyY2lINnIvdU0vV0RVeGpBNGhvaE0zQWxSSmJhTE92eFI4TUowMHY2?=
 =?utf-8?B?K1RZSHltYkN5Yk44LzgyMlJhZjZGOU1XTklIS01QREJkSEhjVEMwcjJ5RTdo?=
 =?utf-8?B?STg3U3NmMksvOFUwWktQb2FWbTU0dE0yN0sybmdKN3N4SVRTak5ITEhaMDFI?=
 =?utf-8?B?V2JMRXF3dFpucHRyY0ZyS2RFa0NXV3FjT0R4V1dxMUlwQVJWeHlYL2RJTC9i?=
 =?utf-8?B?L0lWbUovRFR4Q2NHVXlwb0JJdkFZRHBWOUIrUURaaUd1a2krVWtmK05oem1z?=
 =?utf-8?B?WlVyVkh2YjF0VzNLTmVkVFphOUxrYzk5ek1VQm9nZTFCazR0RXh4cFo4THQ3?=
 =?utf-8?B?eXA2RXc2ekpnVEhaTHlqclZ1UTV5K2Qzc3V2UzYxbXh0cEoxY090UDJISHl3?=
 =?utf-8?B?eXN1WUk0ejZnNkw0eWVzOVI1V1lJaElwdEVQQ3dvSDBmaDVlY0tjbGZ5RW9V?=
 =?utf-8?B?L1pEMytzY2QrTVUvRUo1YWFlVS9IdzU3Zms2WGpxcEt0aDUvQnVwdkxjcjlJ?=
 =?utf-8?B?T1lTM1dpZHh6MXlFbkhXODlZd2FxeGc1NGlzQTFJSXZhaFdUUGdJamIwUk50?=
 =?utf-8?B?NkZ2a0FZQlIzanNXeGF1aE03SHg1OWNFRWgxeW9JN2FrS1RTR0UvbXdQYTdO?=
 =?utf-8?B?WFM1aW1XL1NnWmpLNnFzVHZ5RkV6WEVFK2NlbHAwbXBtOTVoRGxNcVg2WkNN?=
 =?utf-8?Q?jSQM7nhoQ+MlU4cw=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <7DCCDD831DE3A84287876D329A14C5F7@GBRP265.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: GfbDIMkjnhEGTz4QpY7NdmGNIXMmGTCOt5TQlkq3nXxG/0SfWEXtRCMtVNWJ9l9ZZO1ZMJJaOGt+FLrnGWYZ66kLMGPI6EblzjD042Bydjg8PuMsYorDWeVo9NyfHZt5d+khlxV+e00x4tJNLggLkAYaecKxMyLE/XBT9njrSutXdphooLxVFpGZ0gwsTAywBswg3Re1rvGu7KHHiVp7dvZLiOJFivpfakUw9HVxnjGM5feoP6KjUWCV2qLXZhApax9+u3nD1doX0vuwF9eGzNyqZlUC3F2377uFhOq+AB38XJGqMTxXlkjE4NOft6+aSmykg0G+c+nEB6uTl5URfQ==
X-OriginatorOrg: imgtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 37776999-4ebb-465d-0bb2-08df56b6af18
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 12:11:13.1266 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d5fd8bb-e8c2-4e0a-8dd5-2c264f7140fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9pBm8dQagh0yvg0BMOSipCUrO4EDD10XpGKqx3fBdSEEFTnXcwir3eZz7Vkvmzp+ZQehOSrd1rnA6om3ers/anCKL7wnpzazY+xNO/7bwJk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOYP265MB1920
X-Proofpoint-GUID: Tzwq87VDdS32phwAv5ybZPmMGYrUsrxi
X-Proofpoint-ORIG-GUID: Tzwq87VDdS32phwAv5ybZPmMGYrUsrxi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfX/95ws3miIeYO
 j/1lvX+yeKEJl8O1/HYNJ2IPzUslc31h3UVg8Nu1GQduDLGwWwj5j2sAIZNtWRfB2pFC8/ecL1E
 0VrmcV1YQCiHo0Xmu1JDxH8ekjwsDeP24gc5izIhDnp5z3FWy50Q8yQ2iaSBF3xGl5LGPOPtvwh
 r0E6pVBX/BNNJH3uO2RQsiQBfUwFToUNakDMMDpAUJ2gc8ejZYLaDDkKVGl5lLwPwi6pZzdkNrM
 TblW2mlbdVSjBLcBFuhJi+ZPB4NKLlf0AQCTMQDGkoTaYOWCC+zq6pKQufOVYdoN7dNxzCOCJbm
 n5BTzPsr3K9HhG7Osh3OCF6pn8Gbv230y00Etv93zlzf0bRQE/n1uGRyltm9sJSpaNJzRZ53UgF
 kAV22ByYgTaP8SHuoN54Ir3YAVMBfPK+SOA5IetjjP/+eJG8XgL0UN847xGCul3/WxHIv/89cXH
 IBgYGrMyulAlI2BQdFg==
X-Authority-Analysis: v=2.4 cv=G6uJgNk5 c=1 sm=1 tr=0 ts=6b1a96e4 cx=c_pps
 a=GVLDO2oxNd/rNn+uHu8Ung==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=NgoYpvdbvlAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22 a=QyXUC8HyAAAA:8
 a=r_1tXGB3AAAA:8 a=e5mUnYsNAAAA:8 a=OLtc3zmlOJ09eQEGGnAA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfX/emQuNvgx0hf
 T7crQC+RtI4T3p8PalNZDt5/IU7eHbLH8A7B1YIEl2rMidJBXLHtfqhAFVpFXvRRP/1qeezjmhh
 howTqO10fnInO0A0u18gR4oEXF65/wM=
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTExLTE4IGF0IDIzOjQ1ICswMjAwLCBWaWxsZSBTeXJqYWxhIHdyb3RlOg0K
PiBGcm9tOiBWaWxsZSBTeXJqw6Rsw6QgPHZpbGxlLnN5cmphbGFAbGludXguaW50ZWwuY29tPg0K
PiANCj4gaW9yZWFkNjQoKSBhbmQgaW93cml0ZTY0KCkgYXJlIHByb3ZpZGVkIGJ5IGFzbS1nZW5l
cmljL2lvLmggb24gNjRiaXQNCj4gYXJjaGl0ZWN0dXJlcyB0aGF0IHVzZSBpdCwgc3VjaCBhcyBh
cm02NCwgYnV0IG5vdCBvbiBhbGwgYXJjaGl0ZWN0dXJlcy4NCj4gSW5jbHVkZSBsaW51eC9pby02
NC1ub25hdG9taWMtbG8taGkuaCwgd2hpY2ggb25seSBzdXBwbGllcyB0aGVtIHdoZW4gdGhlDQo+
IGFyY2hpdGVjdHVyZSBkb2Vzbid0LCBzbyB0aGUgZHJpdmVyIGNhbiBiZSBidWlsdCB3aXRoIENP
TVBJTEVfVEVTVD15DQo+IGVsc2V3aGVyZS4gVGhlcmUgaXMgbm8gZnVuY3Rpb25hbCBjaGFuZ2Ug
b24gYXJjaGl0ZWN0dXJlcyB0aGF0IHByb3ZpZGUNCj4gbmF0aXZlIDY0LWJpdCBhY2Nlc3NvcnMu
DQo+IA0KPiBDYzogQWxlc3NpbyBCZWxsZSA8YWxlc3Npby5iZWxsZUBpbWd0ZWMuY29tPg0KPiBD
YzogTHVpZ2kgU2FudGl2ZXR0aSA8bHVpZ2kuc2FudGl2ZXR0aUBpbWd0ZWMuY29tPg0KPiBDYzog
aW1hZ2luYXRpb25AbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFNpZ25lZC1vZmYtYnk6IFZpbGxl
IFN5cmrDpGzDpCA8dmlsbGUuc3lyamFsYUBsaW51eC5pbnRlbC5jb20+DQoNClJldmlld2VkLWJ5
OiBBbGVzc2lvIEJlbGxlIDxhbGVzc2lvLmJlbGxlQGltZ3RlYy5jb20+DQoNClRoYW5rcywNCkFs
ZXNzaW8NCg0KPiAtLS0NCj4gIGRyaXZlcnMvZ3B1L2RybS9pbWFnaW5hdGlvbi9wdnJfZGV2aWNl
LmggfCAxICsNCj4gIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKQ0KPiANCj4gZGlmZiAt
LWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9pbWFnaW5hdGlvbi9wdnJfZGV2aWNlLmggYi9kcml2ZXJz
L2dwdS9kcm0vaW1hZ2luYXRpb24vcHZyX2RldmljZS5oDQo+IGluZGV4IGMyNDYxMjJiNGNhZi4u
OTc1YjRlNjcxNDE4IDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaW1hZ2luYXRpb24v
cHZyX2RldmljZS5oDQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pbWFnaW5hdGlvbi9wdnJfZGV2
aWNlLmgNCj4gQEAgLTE5LDYgKzE5LDcgQEANCj4gICNpbmNsdWRlIDxsaW51eC9jb21waWxlcl90
eXBlcy5oPg0KPiAgI2luY2x1ZGUgPGxpbnV4L2RldmljZS5oPg0KPiAgI2luY2x1ZGUgPGxpbnV4
L2lvLmg+DQo+ICsjaW5jbHVkZSA8bGludXgvaW8tNjQtbm9uYXRvbWljLWxvLWhpLmg+DQo+ICAj
aW5jbHVkZSA8bGludXgvaW9wb2xsLmg+DQo+ICAjaW5jbHVkZSA8bGludXgva2VybmVsLmg+DQo+
ICAjaW5jbHVkZSA8bGludXgvbWF0aC5oPg0KDQo=
