Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70728606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=CMy/sG5t;
	dkim=pass (1024-bit key) header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=j/ORsGdA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CBB3F10EDB5;
	Wed, 16 Dec 2026 15:36:27 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49980112A35;
 Wed, 16 Dec 2026 15:36:16 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BGB0Yb13151339; Wed, 16 Dec 2026 15:36:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 dk201812; bh=7owjRRvP7KGSnb02R6BKl0iWvTA04ktQV2GTpycrMkY=; b=CMy
 /sG5twbCqpVderqKc/InC2mYz8XEsXpmthogGR9kXFKpCb2lEzAdyz5yj2T4STRN
 HZ3VWXaVFlbJL/g8+ueb+WEkiWBppNTtMaLRvA/MgpkGeSQhB+8pzGjl3Eho1nXq
 jluatvaHKY06NJfnIfYqvZm656svYympkc30WukQWQ2qf00lMetJS76QHDx0ONBm
 H5s5M5jrjew3qO4G6hOI2qDyATo0/IYBB9v5WiuGJmXPdRDqUIiAxBkdj2F6C/nN
 H+Z4KQY2tW6YXoqRgnn4z8fxwv9kFoPEjgmobP0E+1R7BNQ4ztRzpLUa7CDQ9J1j
 fWSs69s2jDtbjUgBaVA==
Received: from cwxp265cu009.outbound.protection.outlook.com
 (mail-ukwestazon11021101.outbound.protection.outlook.com [52.101.100.101])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jgwdwkdck-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT
 key_exchange=secp256r1); Wed, 16 Dec 2026 15:36:05 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wQ75ctUgaEqfwzRwIGSSsGoGHIuRQnJVq2nDRsTXMLgZ/5OFfslH27FGTMjIpxog9Lj6idaqua9qOMs4pt9rEfeG4BwGeIRSsdZ1K5/VRJXPmXHN5de+MFYxU8ETrxEyVJ2zvWKaQHM7Jy6L5u15ja1EpROmpUwz62Vjx9+me4NKSNtm2ncknUWrA/pEx7/RjGKN91vQEPYuTXkEvPFV9vcINZrZpnbeWVVpKOooj428iV3c2/7v8COKO3AJ252SUazPknxkGv7oPeEzxOKL4S6AtRsHGiwMIC+YgUQaxDrOQxK+hwBaHqp5NfeRXJ0QWQMnbYyqVSobtg4O36rc6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7owjRRvP7KGSnb02R6BKl0iWvTA04ktQV2GTpycrMkY=;
 b=l8rEJ/F1bl0hPUbg9qtXSld89VI5bfk7avryvYE6YEHCSwNh+UgbqkWbTuGZ5QZ/vfz+QNOBJKJISIJ+BoqLuijZxivyRT6ZcJq9LgR7Le4i3elqBDDda4Z+FudU5FSixN2i/F+u9u+PcrbNiD7LlxLRsrgVhDW82Hq8FM7Ms2sH/yOLIe0345518uclE2F1D7mTtckig0JzhB8EJaCFtavifE9UqgbcA43Iv5vKK0iEJleZwdcx46kpx2lR82CBCyRvss0elv7zD0lBVCKFQrpWsSNIxSPfGwTkQQo9jPVK26aPTLEU16XEAZIF9Atc0v9nC26KhsLMhbsWcCWreg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=imgtec.com; dmarc=pass action=none header.from=imgtec.com;
 dkim=pass header.d=imgtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=IMGTecCRM.onmicrosoft.com; s=selector2-IMGTecCRM-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7owjRRvP7KGSnb02R6BKl0iWvTA04ktQV2GTpycrMkY=;
 b=j/ORsGdAbORMgoDKA0DRg6P28HJAJ8LWmzKnZAwaX1NJRakvvx/gHKnVY2gpr5zT0JSjRRsnq+t8aDQYFbUP7eRi7JwMhod1A8jVJ7HRlIFi2/e+0nUu5XEd98e8szGuVzUv+2xPl65XjRyjiB5CGxcQ7pDY4HatDw9PbRVDPks=
Received: from LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:2ee::7)
 by LOEP265MB447769.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:505::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 15:36:02 +0000
Received: from LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
 ([fe80::3ee9:8c49:ba94:4237]) by LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
 ([fe80::3ee9:8c49:ba94:4237%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 15:36:02 +0000
From: Alessio Belle <Alessio.Belle@imgtec.com>
To: "uwu@icenowy.me" <uwu@icenowy.me>
CC: Luigi Santivetti <Luigi.Santivetti@imgtec.com>, "tzimmermann@suse.de"
 <tzimmermann@suse.de>, "imagination@lists.freedesktop.org"
 <imagination@lists.freedesktop.org>, "simona@ffwll.ch" <simona@ffwll.ch>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "airlied@gmail.com" <airlied@gmail.com>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "maarten.lankhorst@linux.intel.com"
 <maarten.lankhorst@linux.intel.com>, "mripard@kernel.org"
 <mripard@kernel.org>
Subject: Re: [PATCH] drm/imagination: Clarify expectations of experimental
 support
Thread-Topic: [PATCH] drm/imagination: Clarify expectations of experimental
 support
Thread-Index: AQHdjLGtJIYaG6YjBkypEsB+yHTQnLdfHXCAgACve4A=
Date: Wed, 16 Dec 2026 15:36:02 +0000
Message-ID: <d7b97e5b5ddcc0f61f184e3cd62235c8cdb2256c.camel@imgtec.com>
References: <20261215-exp-hw-support-doc-update-v1-1-3a0543cad5f7@imgtec.com>
 <dea1769a7a799dac227663d2e26d57fa073404f3.camel@icenowy.me>
In-Reply-To: <dea1769a7a799dac227663d2e26d57fa073404f3.camel@icenowy.me>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=imgtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LO0P265MB7076:EE_|LOEP265MB447769:EE_
x-ms-office365-filtering-correlation-id: 2dc792a1-7098-4536-3d18-08df5b8a4aac
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|22082099003|18002099003|38070700021|10067099003|261022075727099003|261022115727099003|261022105027099003|261021123027099003|261026121527099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|4143699003|56012099006;
x-microsoft-antispam-message-info: 6tRoxtFMzTPxUelo1bthD/VDBJPLGJ503/CCImX3+NpKLz11vTRdIyRlXzuQAm1ke69DAEU1FV5dPCOHztsJ6YL+y9as1w+YqjUfKmz2lITigCn2EXIxKFf10QQejc/A1XOEvqyLxy1vFUCq7ADlJVAhp8EXgP9tzELiwaHrtdYHxzaIsmewHMBcdth1H9yACIl2cVKNXetO+FYDyo/mljo8p6++cz+9ll9hcIZI5j9phMPbLwlXzVuDBj5CYeUElZ+Xnf96k04ucvA8XG3E9ClFg/P0doz861i8+gD404rH1bzvm+cdiPIh3om2xAy7sd7O12dRJBkd8dNmrtSg4zEvD05T2vEgt2J3I/Mdb6wVNaPJ4jMTvNCanCGTRA78Mw0DLyJ6QZ2DPobIIaMmhodz9bauSMzJ1fJ0LBYcFJB04Bu1H1YK65PoCpZSiB7HjsqDemuZRtwX1P4VBiOnkBYrWoX4I6Y0Me4xgaIczouuXo5sPqeTcUOh+Il2dqOvB1LQ7c6MVREkGWpG6sPolmpESfutTQGDOHIEgU014ciyCTnnMeFSWSe6SvJVZps2EHAMGSSDl3p5d5TCcLb9jVtuEk5hbVYrp6zVFS4ktBIEGBQIH4SdElAK4icRjJkw9opOBmwuxjIJ/dIHmadqCez/4883v6No76N90sPtCU0RjTs/88IivAn9UHP7Uw3qNBlDLmJNOQWBDP1nmdbGakNpBcUK3vcbSoQMggRxTDw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(22082099003)(18002099003)(38070700021)(10067099003)(261022075727099003)(261022115727099003)(261022105027099003)(261021123027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(4143699003)(56012099006);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RVY3OWUxMzRCMHNBMGRvV0t6a2R0U1Z5WnpVeC85dWp1KzFZZm9HdzNhcWNq?=
 =?utf-8?B?N3o4aG1TQWZ0QzgxVTlVdGF5MzVGVHVsSDREUlE4aUtpTDgxdTNwMmo1SE1o?=
 =?utf-8?B?S09aaXhpSGNPbWkycTVydmZkWW4yUWgxOW9kbEFZSEpCWmQzclh0SUNhUVRG?=
 =?utf-8?B?N0JqbzRaUGlvTVVVMFNKaWQ1ck93VithTmh3N3lBaCt4UnBqRFhFVVVzRHZ4?=
 =?utf-8?B?RlN0QjFISnc2TkdPaVJadDJiZm52V0ZJUGhXQXJkR3l6aW8rdENxbEJJYis2?=
 =?utf-8?B?UkdlNGM1VTU3UHN1S3dPVnJBRUFINkNDLzRNYlQzKzI3akJlMDVTZXlxd2dY?=
 =?utf-8?B?SlVsTGczbnU5RHhtbWlnK2xWU21DM1pYKzY2R3ZMclgwT1BCL3hXcEQwYlJ1?=
 =?utf-8?B?TzYrampWMUMyWnRtcmlJbk5lK1AvS2lzK3ZmS24yWStoQTJmdThwVE5vdEV0?=
 =?utf-8?B?dlJ0ZWdWODRhd1pDVitHYkVINFpWaFNJTzh4ZVRxTERUcEp5cUtrVzNIOTl0?=
 =?utf-8?B?WkFXcTIwVlZIY3I4RUhmWVExYy9XdGE4d2pMOUJUNW5QTm9seDZrTmovOGpi?=
 =?utf-8?B?eWhNRmhxQUwvMCtlQlZkQ0dRZXg3YWxUT1htaTZTL2VaWS9nNzFudzhrSklB?=
 =?utf-8?B?R25zMU9ERkdZRTBCdzlWaWJUSWM3c0tWOGxjMEh4dHpCWmZDYjh6TlhTWFZQ?=
 =?utf-8?B?M1dsK2JkT09seEFHOGg0YU9WbHlQMU9zYTFwTVk4TGhlbTdhZlIwTkxTT3Fw?=
 =?utf-8?B?Sngyd2J3S0MzSWIzOWxoT1I5ZlVKWFhvZmU4a2lFRTArRldQcHVyTjhYWUg0?=
 =?utf-8?B?aDZoTTQ3a3dndC9yUlpNM1V2cjNXVFoyK203Z2k4d05QMEhxWE1RZXdmdTJz?=
 =?utf-8?B?UHZzdEt5L0VkUDB1WXNPWWlLc1hjVFJvVVRJUXMyd1Vla2J0L21zZWFPbERi?=
 =?utf-8?B?dEZZdnlGZHJGRzh1NU04ZWprQkdvRkg5bmFOZGtzZG5ra0hCemJNT25GRHkx?=
 =?utf-8?B?cVQ3RFAxTGtxQW04YmtCQWlzUTlPTDZLZlRnQkdrZk9YV013OVNDV1JpNlJ1?=
 =?utf-8?B?YW91SlRkNXFIYkthcXNHZng5eFlGU21BN1hDSGhLanN3ZTZjNlVwcjdERmlZ?=
 =?utf-8?B?bjRJenhKQTdpcldYS0xYM3NqNkMxcTFNaEZrczRMQm1PRnh6WWZGdGVBdGZa?=
 =?utf-8?B?bExpYmM4aVVtT0Vab3pGeWxtWVZBK3RlTTFEWVpqL0dmRlIycTlzNXlBWlFz?=
 =?utf-8?B?QmZPanc3K3Fkak9RS0R1R2JnK3grSGN4QWFVOFJ1RU9QdlZSekZFYXBLYyti?=
 =?utf-8?B?c2RnRjFNMG9GOHVPT0xQbGRRMUNvamh4ZUEvM0lxeHYraFN6UXJHSThkUEU2?=
 =?utf-8?B?Uk5hNDB0eEVGRU83cDVsWWlncDQyeWhMZ3A0K25RckhQT3BsOWoxaXl5UlFU?=
 =?utf-8?B?OFdsNDFNdTNVY3JHamloWjNQckplUVJHWnRIZk0rc2ZnUmY0QTZJRGJmTSth?=
 =?utf-8?B?QWNETFAxVE02YWJsbFo1Y0prclhsNktiWGF2dExUU2RjaXMvYVRKUkpqT2dy?=
 =?utf-8?B?T2RNSnFRTzlwZjh2YTVONE5iUFhuNDJzdE9VdnE4NUQzMDZlZnZEeDY0a29o?=
 =?utf-8?B?WUxvclc4dmp6Z1I4N201dW8wRDZxQzVjOUdWWjVhUmp0L0dxRVJXR2YvMzZy?=
 =?utf-8?B?NmFZSjFnaVBtcnhVSUxZRjdxb1lzS002ZDZqampnYTZMcDlLdnl5Tyt3YU9B?=
 =?utf-8?B?c3Z5VlpLZDFyTktTYzBsU2Z1cU5sYUt5NDM4TDhTemRHV1BiTmVQT3I0T0lQ?=
 =?utf-8?B?Ukl5REgycXR4d0M1K0I2NUMxdXN0U2hLVmhEb2xoVE11TWhwbU8wSFEvR3F2?=
 =?utf-8?B?TnViU1ZxZlZCTnNNdGxvQ0dWakVkRkpnYTM2RWtTM2FERmVING9XQWVSaVlt?=
 =?utf-8?B?RGxINWJMVlAxNzVMTFMyZU0yalNuQWNyeE55akM1QVBaL0JzVlllUlA4YXpQ?=
 =?utf-8?B?bzBleVZ6WjZwSld1TWVMbGVtby9vWWZxTWVYdHp6bm9VUjl5NjNaa1BqbmFy?=
 =?utf-8?B?QnBqcXJjd2dCd2pPNDBlbVFKU2RuL2s3VUQxN1RaK2Jid0ZHMGpxSnF4TWNN?=
 =?utf-8?B?cVNKK3FMMVM4SmNtdXcvVHBnckpmMWZLUklZNXoxOFpRMHJpREFQZEJoWlVI?=
 =?utf-8?B?SjVYNCtKWlpLSHJlQ3B4cXE1Y3h6ZTc0Nm9Sb0k0RWhsS01yYjUyOURHdVRQ?=
 =?utf-8?B?dUVRL0pURVVZR29OZWVBRmdOT0lMaHkvK05IODEzZTZ0Z3RrWTIzb1hrSG1V?=
 =?utf-8?B?VEZOTk1oR1RkcDBJNmJOakJ5b2tmYlJINGw2dmc5VHNIMmx3VUI5SEx2TWpj?=
 =?utf-8?Q?QKuYUJARao0siGog=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <D45DF6E46A6DF34EB16D5EB25531889D@GBRP265.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: O1tPgYLbFeQpUC6nevBC9weJO6nhB4kN4gyeuSq4GJDSK5Cec6VOTxsTGAXD6xe4Sgu+rXQXYeHEai2ho1e3phe1Pu9bD+wNjh0XdZy+jHQhvrJmflTErE+qLLzW3CxxFs8oUUiJtv9menymQvWY80VFw9+1F++6xsNghxXtYNS7gV+VN3HhPE1a7l3sRUXegDsNYGzAf8tKB9m9osK1KUxxM8vsvRrWutkpAhOMkJaWcEq8PHn498JiOZJmv7cQtff39sG8ugDNaIsPMnAFPMpM8LoWSgHVwmpi6x2QCHlMJ5E+gAYbNoNb/5+9jHVXlJ2RUyWGQt5AazEstjO/lw==
X-OriginatorOrg: imgtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 2dc792a1-7098-4536-3d18-08df5b8a4aac
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 15:36:02.5945 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d5fd8bb-e8c2-4e0a-8dd5-2c264f7140fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mVCRHBDzOWP6FgiIj3/Lg+oTMfnXMJWU05TV2CGJYZ0XBzlDtsijYeemtHU1zWKp4oJ9+ps8ROhW0J1xxYY/b4fSlh1ElFe+U6smR1SExXo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOEP265MB447769
X-Authority-Analysis: v=2.4 cv=W6+txhWk c=1 sm=1 tr=0 ts=6b22afe5 cx=c_pps
 a=N7A7ooe4fxySEW+8sGxlBQ==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=NgoYpvdbvlAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22 a=r_1tXGB3AAAA:8
 a=wbXFNE0olRplOI9P6DMA:9 a=QEXdDO2ut3YA:10 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: rndEqmpLbX0BGORs25fTePv3Pkt6SoiT
X-Proofpoint-GUID: rndEqmpLbX0BGORs25fTePv3Pkt6SoiT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfX69uJTTSto4Ng
 5/re7GP7JJ2LFYUErucrWw+YLjdYql6nZhtn/58XF8skiFj5BF5Wdn0ZChbnAH/5WAXYL2YCwJ6
 gG2AspD+L1LxwmaF7wlkaJ4iwgKj+uiWxpDcgdCQBpdRs2o0hReWJ9Z5dDhhzKJ8Y3+h1y5q/zZ
 xjKKCGSkKMrg9/QzFRrc1a1HnVFxIfJ2h5ioYMdmwGHcu/4JT0xD3CA5rsE0dRrhx+DCelyVhgD
 PbH21PrTHh7gtfP8GP4YGXA+WbWBZS0c43ssi+6MQDX4P0RNItZfY+G01tU0N7lil5bPhfAujE+
 F6WIHPKxhIiTsDaOPedPAow7xHSG1u5RKBBLIxEJ58G4uppmy+9IQPHJ9tINWqv0xCjCumBlStc
 E04fvnly5Iw5mUd7rLTpZFNbaDvEr6DuZT6hM09p9XnD3rXEtN8A8BtOKeGS1/ZYDcthNTQYLVg
 mrYXXiDQhDMaRr2W9Ow==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfX/0ZWvn/iA7Fs
 7KxLDoi5VXUzVnkZmhlsh+6+BR8m0iOGJyNWWVxNoYdTKzORRvV4IVtOJj4UnDur+Kp7rR5/0h7
 IDguUIOR57qXWddDEmURcJTckt0SvAA=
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSWNlbm93eSwNCg0KT24gV2VkLCAyMDI2LTEyLTE2IGF0IDEzOjA3ICswODAwLCBJY2Vub3d5
IFpoZW5nIHdyb3RlOg0KPiDlnKggMjAyNi0xMi0xNeS6jOeahCAxNjozMCArMDAwMO+8jEFsZXNz
aW8gQmVsbGXlhpnpgZPvvJoNCj4gPiBDb3JlcyBtYXJrZWQgYXMgZXhwZXJpbWVudGFsIGFyZSB0
aG9zZSBrbm93biB0byBiZSBzb21ld2hhdCB3b3JraW5nDQo+ID4gYmV5b25kIGJvb3RpbmcgdGhl
IGZpcm13YXJlLCBidXQgYXJlIG1pc3NpbmcgdGhlIGxldmVsIG9mIHRlc3RpbmcNCj4gPiByZXF1
aXJlZCB0byBjb25maXJtIHRoYXQgVUFQSSwgZHJpdmVyIGFuZCBmaXJtd2FyZSB3b24ndCBuZWVk
IGFueQ0KPiA+IGZ1cnRoZXIgdXBkYXRlcyB0byBmdWxseSBzdXBwb3J0IHRoZW0uDQo+ID4gDQo+
ID4gU2lnbmVkLW9mZi1ieTogQWxlc3NpbyBCZWxsZSA8YWxlc3Npby5iZWxsZUBpbWd0ZWMuY29t
Pg0KPiA+IC0tLQ0KPiA+ICBkcml2ZXJzL2dwdS9kcm0vaW1hZ2luYXRpb24vcHZyX2RldmljZS5j
IHwgNiArKysrLS0NCj4gPiAgMSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgMiBkZWxl
dGlvbnMoLSkNCj4gPiANCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2ltYWdpbmF0
aW9uL3B2cl9kZXZpY2UuYyBiL2RyaXZlcnMvZ3B1L2RybS9pbWFnaW5hdGlvbi9wdnJfZGV2aWNl
LmMNCj4gPiBpbmRleCA5OTI1MDlkOTVkMjguLjdhNmNkYWQ0ZWE2YiAxMDA2NDQNCj4gPiAtLS0g
YS9kcml2ZXJzL2dwdS9kcm0vaW1hZ2luYXRpb24vcHZyX2RldmljZS5jDQo+ID4gKysrIGIvZHJp
dmVycy9ncHUvZHJtL2ltYWdpbmF0aW9uL3B2cl9kZXZpY2UuYw0KPiA+IEBAIC01MTgsNyArNTE4
LDkgQEAgTU9EVUxFX1BBUk1fREVTQyhleHBfaHdfc3VwcG9ydCwgIkJ5cGFzcyBydW50aW1lIGNo
ZWNrcyBmb3IgZnVsbHkgc3VwcG9ydGVkIEdQVQ0KPiA+ICAgKiB2ZXJzaW9uIG9mIHRoZSBkcml2
ZXIuDQo+ID4gICAqDQo+ID4gICAqIEBQVlJfR1BVX1VOS05PV046IENvcmVzIHRoYXQgYXJlIHVu
a25vd24gdG8gdGhlIGRyaXZlci4gVGhlc2UgbWF5IG5vdCBldmVuIGV4aXN0Lg0KPiA+IC0gKiBA
UFZSX0dQVV9FWFBFUklNRU5UQUw6IENvcmVzIHRoYXQgaGF2ZSBleHBlcmltZW50YWwgc3VwcG9y
dC4NCj4gPiArICogQFBWUl9HUFVfRVhQRVJJTUVOVEFMOiBDb3JlcyB0aGF0IGhhdmUgZXhwZXJp
bWVudGFsIHN1cHBvcnQuIFRoaXMgdHlwZSBvZiBzdXBwb3J0DQo+ID4gKyAqICAgICAgICAgICAg
ICAgICAgICAgICAgY29tZXMgd2l0aCBubyBndWFyYW50ZWVzOiBpdCBtYXkgYmUgYnJva2VuLCBy
ZXF1aXJlIFVBUEksDQo+ID4gKyAqICAgICAgICAgICAgICAgICAgICAgICAgZHJpdmVyIGFuZC9v
ciBmaXJtd2FyZSB1cGRhdGVzLCBhbmQgbWF5IGJlIHJlbW92ZWQuDQo+IA0KPiBXZWxsLCBJIHRo
aW5rIHRoYXQgdGhlcmUncyBjdXJyZW50bHkgbm8gQlZOQ3MgbGlzdGVkIGFzDQo+IFBWUl9HUFVf
RVhQRVJJTUVOVEFMIGFmdGVyIDM2LjUyLjEwNC4xODIgaXMgcHJvbW90ZWQgdG8gUFZSX0dQVV9T
VVBQT1JURUQsDQo+IGFsdGhvdWdoIHRoaW5ncyBsaWtlIDM2LjU2LjEwNC4xODMgb3IgQlhFLSog
YXJlIHRlc3RlZCBieSB0aGUgY29tbXVuaXR5IGFuZA0KPiBtaWdodCBzYXRpc2Z5IHRoaXMgY3Jp
dGVyaWEgaGVyZS4NCg0KWWVzIHRob3NlIGFuZCBJIHRoaW5rIEdYNjI1MCB3b3VsZCBxdWFsaWZ5
LiBUaGVyZSB3YXMgYSByZXF1ZXN0IGZvciBvbmUgb2YgdGhlDQpCWEUgY29yZXMsIGJ1dCBJJ2Qg
ZXhwZWN0IG90aGVycyB0byBiZSBhZGRlZCBhcyB3ZWxsIHNvb24sIG9yIHBvc3NpYmx5IHdlIGNv
dWxkDQpkbyBpdCBvdXJzZWx2ZXMuDQoNClRoYW5rcywNCkFsZXNzaW8NCg0KPiANCj4gVGhhbmtz
LA0KPiBJY2Vub3d5DQo+IA0KPiA+ICAgKiBAUFZSX0dQVV9TVVBQT1JURUQ6IENvcmVzIHRoYXQg
YXJlIHN1cHBvcnRlZCBhbmQgbWFpbnRhaW5lZC4NCj4gPiAgICovDQo+ID4gIGVudW0gcHZyX2dw
dV9zdXBwb3J0X2xldmVsIHsNCj4gPiBAQCAtNTYwLDcgKzU2Miw3IEBAIHB2cl9jaGVja19ncHVf
c3VwcG9ydGVkKHN0cnVjdCBwdnJfZGV2aWNlICpwdnJfZGV2LA0KPiA+ICAJCQlyZXR1cm4gLUVO
T0RFVjsNCj4gPiAgCQl9DQo+ID4gIA0KPiA+IC0JCWRybV93YXJuKGRybV9kZXYsICJSdW5uaW5n
IG9uIHVuc3VwcG9ydGVkIGhhcmR3YXJlOyB5b3UgbWF5IGVuY291bnRlciBidWdzISIpOw0KPiA+
ICsJCWRybV93YXJuKGRybV9kZXYsICJSdW5uaW5nIG9uIGhhcmR3YXJlIHdpdGggZXhwZXJpbWVu
dGFsIHN1cHBvcnQ7IHlvdSBtYXkgZW5jb3VudGVyIGJ1Z3MhIik7DQo+ID4gIAkJYnJlYWs7DQo+
ID4gIA0KPiA+ICAJLyogTk9URTogVGhpcyBjb2RlIHBhdGggbWF5IGluZGljYXRlIG1pc2JlaGF2
aW5nIGhhcmR3YXJlLiAqLw0KPiA+IA0KPiA+IC0tLQ0KPiA+IGJhc2UtY29tbWl0OiBhN2FiMzI0
NmU1NjMyYzkyYTEwMGU3NTgyZDA4YjFiODZiYTQyMDVkDQo+ID4gY2hhbmdlLWlkOiAyMDI2MTIx
NS1leHAtaHctc3VwcG9ydC1kb2MtdXBkYXRlLThkNmE0NjVjNzk0Mg0KPiA+IA0KPiA+IEJlc3Qg
cmVnYXJkcywNCj4gPiAtLSAgDQo+ID4gQWxlc3NpbyBCZWxsZSA8YWxlc3Npby5iZWxsZUBpbWd0
ZWMuY29tPg0KDQo=
