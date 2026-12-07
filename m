Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB6A606A326
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=advantech.com header.i=@advantech.com header.a=rsa-sha256 header.s=selector2 header.b=r9/PCqcP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A193D10F48C;
	Mon,  7 Dec 2026 16:31:50 +0000 (UTC)
Received: from TYPPR03CU001.outbound.protection.outlook.com
 (mail-japaneastazon11022093.outbound.protection.outlook.com [52.101.126.93])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 408E510F484
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 16:31:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RmkXhZNX4yFpkVvlO2MkAYlp/vvGJqzi7iS5VbaICr8IAn2bRa/n1zJQWWfxPQNNIJNk5JSWK+YJ+F7R5gThX3AkofX/pRPqJFk11tMuoFmJNYT4FL44h9LyNHKzR6JSfpK7kgRf//jDOKc865/7KxVUEjMq47tL822nem8E1gxlrzW22yKY+cJDX4U6u/POIrlQ33jpmOc9TjxNzejAOAFZr1DgAiaH+73zIckXHb3sFcKdNwE3ZTcGEcnjfuL4v5QB8TQFt2vFiPEVrKkryPR1hKX1KbVpvo+bMD1yVG05wzZPbIF782UcwAV3qKN0rQLwVeFgDRcuxTupoRKRYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YIDA4EvGkM3gNUBidMlFC0Z1TFAP2IMFqrE6RhtYREw=;
 b=FKTMlyP2dKqF/U1UtpLi3JqxmdNan/UxB+fmTEVitcW2rA4hGLzehzuFBYYbGr71WEzKpg+azrdqmJE8pASceWwQG1ULHGv1mShWJsvj8KVl38duoKyEz6E5Q8mg9OihzFaVGssiaPco9tB5BMwRL5hZP2M21kHiGGj4qRZpem1wZ2CN6whbNIxJsAXC3oFP08g8oaTpsbtLT0VWRy+d4oZZqALlfG8Ut+j5fTQAh3qn4OreqEa9T6VnZ7CTtb40xTqmQAbZBllqLNSaWZFrpvqONblSuTV/9+liq3ecFrzS/bap3gV0FhnbH+2DBMtxlwbt7Kw5oaXMcJhwcGCzXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=advantech.de; dmarc=pass action=none header.from=advantech.com; 
 dkim=pass header.d=advantech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=advantech.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YIDA4EvGkM3gNUBidMlFC0Z1TFAP2IMFqrE6RhtYREw=;
 b=r9/PCqcPgYbPZOrsdfi4MXENQG/FT1pG7qlcpTD1d4To97Z6pq53Fueize1IiM+I5R8aDhJqWEGDwwPktaXDLS4KMfrNmw0JndUhbC9YxmdY4QS50ZmLrGZJun59MBFuXyfGaIfpt4kA0mEEuKjzbJq7spnKqhTAAasghrLm/jp5Stxnxy16qR0PL+r02BeSYZGdYE7VJZFvtJ686uOoqvZYf+0qNx4atoeEUQ3UIf5k3jKM5P51O+kQMx0EJaO23vQ4lKTtORxi+ajj5sWtmjp79pdqXT+WnhOAp9QyBk3M9k3Q+QMowPjmRZEWxsVOdioa0rQ3Uqa9VKqEMHL33Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=advantech.com;
Received: from TY0PR02MB7150.apcprd02.prod.outlook.com (2603:1096:405:8::9) by
 SEZPR02MB5911.apcprd02.prod.outlook.com with HTTP via P2P;
 Mon, 7 Dec 2026 16:31:37 +0000
Received: from TY0PR02MB7150.apcprd02.prod.outlook.com
 ([fe80::b4a4:8ef5:d8f0:169b]) by TY0PR02MB7150.apcprd02.prod.outlook.com
 ([fe80::b4a4:8ef5:d8f0:169b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:31:37 +0000
From: Ramiro Oliveira <ramiro.oliveira@advantech.com>
Date: Mon, 07 Dec 2026 17:31:03 +0100
Subject: [PATCH v3 2/6] gpio: add a driver for Advantech EIO GPIO
 controller
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-upstream-v3-v3-2-edf087ac8ae3@advantech.com>
References: <20261207-upstream-v3-v3-0-edf087ac8ae3@advantech.com>
In-Reply-To: <20261207-upstream-v3-v3-0-edf087ac8ae3@advantech.com>
To: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
 Andi Shyti <andi.shyti@kernel.org>, Daniel Thompson <danielt@kernel.org>, 
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>
Cc: linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 linux-gpio@vger.kernel.org, linux-hwmon@vger.kernel.org, 
 linux-i2c@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-fbdev@vger.kernel.org, linux-watchdog@vger.kernel.org, 
 Wenkai Chung <wenkai.chung@advantech.com.tw>, 
 Francisco Aragon-Trivino <francisco.aragon-trivino@advantech.com>, 
 Hongzhi Wang <hongzhi.wang@advantech.com>, 
 Mikhail Tsukerman <mikhail.tsukerman@advantech.com>, 
 Thomas Kastner <thomas.kastner@advantech.com>, 
 Ramiro Oliveira <ramiro.oliveira@advantech.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8838;
 i=ramiro.oliveira@advantech.com; h=from:subject:message-id;
 bh=KoQIxym3WDxeXLS97Vbsd3QBDRbVGnMcEvvTIpgLH9k=;
 b=owEB7QES/pANAwAKAc7t0Ke8vbAJAcsmYgBrFt9UhQPohF96pMAQ0hLMPTDYcp8SJkLMTLVLx
 6k6pi+46XOJAbMEAAEKAB0WIQS1Nkng0ZvJmBKh6GLO7dCnvL2wCQUCaxbfVAAKCRDO7dCnvL2w
 CUIqC/9j5WlVgKPHD1mp0VvTo84PGNsS9gnJWjx6zicCLmlE+Un8x4BTR2YELnLFnpvgw0kyvXI
 rX6euyikB04XaDyDBHek54wjN53XTSWOvp/oZxV3d1G5ww8lQEH24tMy6A6nxuBdo/g2Nw4y0md
 WNiilSX+K+8cdQmYMvm6zcal0ROf78rkYWtmvKNDf38+RAOhIvW2wVH86/EKm/Ufk7w/ATdzE7/
 mBy7s2TP2u2s6IHm9jREvJkpfbqM3TN+Gx5vcKTSgf2MpNdtCjbZxQHAR2DO+s2eKeusd1TalSp
 bnbnj9eFEWplr0a7Z+5o6DLxYDDE2aAKuSlL3TU6A4E8CN2exSMg6HNb7PL3uoJFuFFH6DYJaWr
 0jKY9nbxrxxtpFKfykkY2g8YLJcUqb+Xac7nxzWz+voTPOo/HyRmdF2WGIVL/4a6KMdob6Wcur8
 vxCJhTzPtWchy46vO5E3yFg3Snm77Kreoxi0t7StLZTqKr9wuTogdp7eaVoYtMo/Q8MBY=
X-Developer-Key: i=ramiro.oliveira@advantech.com; a=openpgp;
 fpr=B53649E0D19BC99812A1E862CEEDD0A7BCBDB009
X-ClientProxiedBy: FR4P281CA0179.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b7::9) To TY0PR02MB7150.apcprd02.prod.outlook.com
 (2603:1096:405:8::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TY0PR02MB7150:EE_|SEZPR02MB5911:EE_
X-MS-PublicTrafficType: Email
client-request-id: b85089d9-e563-446b-b0eb-1fd98597634b
request-id: e3ff2f50-7773-4185-1633-08df547f9048
X-MS-Office365-Filtering-Correlation-Id: e3ff2f50-7773-4185-1633-08df547f9048
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|52116014|7416014|1800799024|366016|23010399003|11063799006|22082099003|18002099003|3023799007|55112099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261021135927099003|261021121427099003|261009223027099003|261022113327099003|261022075727099003|261022105027099003|261102123227099003|38350700014;
X-Microsoft-Antispam-Message-Info: VB4a5MPJO6LksbXCetBv9dxsG7KBChMoY7DwkaRFEM81DAN+kwxnMq/X604WgkQc7+e5w+g9Y/2klHmIW79CXVD7zUtierIat6VaS79bKGZWBJEkUb7yfkfxQJdEFdv2ldMkaqYwmD+5Na/FATIM4gh7hlkuALQLwn82DHkQSXaBA9/rZE9o6FjaL+niW5DYASc1Jj12B8Dll8IdvhSP2tDfYu5d+MsrVPvg5K1fqs7TyiX2w/ufTUIbQK8eJdWwHn+VNV35HfdNlQ+nbYJpfrlo3bCRdJjH1XNnw/OVnN7NwP50DijBy3b6BENasb7qSmuKBzELHLV92D4FM11w068ReHhgqUuA4w9V5Ldjgh0sCnlepl5H1p2729QsFs3CB6E+jQCq9vV+cLswaMWbjCzu3/DPp8KpV6pbho4L6tGloixR6BA5RjQwRYdrSMFhqnTkygFLTmQe6FODN436JbyttzYwQoQnF8qbDigFUAZSDFPBU7f69XAypvHbaDNmamYT1A44fXkIK+XECj9zD4YAbV67PU/6GFvP2icl/OxwNj+rY0N2BqqVT87GjHE5Saa00W/asnLzI36o/xp9N8OW2SJBs6IF+cz+5LsmkqAuCbTiTChYfuBJ+0lURjoV7D2GEk60N7z+hsr7o6CotGUhejjncgjU1slD5O3R0sGtObL557zgoTksN7yPOcVGI9cJ5AF83sD+o7NM/1IyVIxfcHjW6vQ/SFK3UXsHusI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(52116014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(22082099003)(18002099003)(3023799007)(55112099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261021135927099003)(261021121427099003)(261009223027099003)(261022113327099003)(261022075727099003)(261022105027099003)(261102123227099003)(38350700014);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MWs2eWlXVGhoaHErcGxPKzBKR3QzQmJ1cUYzSzRVVFcxNjAyZzEyWXdMWFJ1?=
 =?utf-8?B?cDE2TXBEaHBpTVB0bHk0L2NuS04vYWhBeTNJQ1JsN3Mzc2NkNTFwa1BZMGJq?=
 =?utf-8?B?QVJWOExRdzJ5R2ViN3VYaXV3eWZBdzJSQnozTVg2ZUxRZ1dJajNkMDhzelJw?=
 =?utf-8?B?MXFONURJSHRBSEszOThNQXBLL3U1RnpQS0M0bEc2dy9rSlRrOUxpSHVlVTVO?=
 =?utf-8?B?Ym5NVThOa21PQ3RaOTlVbG5nOFpCa2ovMGVhMTluR3VmK1M3MmVycDdpWmJP?=
 =?utf-8?B?TXowTVZmTUZid09lK2t0dHJ4VzUzUWs2Znpndkpib3JzOW15SWpwdXdsT1dP?=
 =?utf-8?B?MU1uZU9zTTU4Qm9hSS96Vzh0SGZaRGZOSGlsZnkrTnFCRUFjWFNnT2Q1RFRz?=
 =?utf-8?B?ekVmRndxNktaVEtNcFBmQ08wTUtON3U3Ykd2UzRKYWdYSDB6YW9RcjFCQ1FH?=
 =?utf-8?B?Z0tOY09iRFdrN3FTYlZvamJEeXBsemxDVkdkbGQzTXQ5Y0JtOTdWbUZoT0Fu?=
 =?utf-8?B?RzZZUm1yZ1BKT2szTlcrNkhjUXlkNEN0K2xwbTl3SERqV2pzdURwNmN1OGpH?=
 =?utf-8?B?N2Q4RGVCZWg2V1kyNVRKR3J1cjg1MUpzd1NXa0JpTEYzSEdnV2lQbWw1K1lW?=
 =?utf-8?B?ajhReTZkd2N0VWgySmFsMGtDUXdFTFRwY0NrZnArbzdTc2xqMXB4dTVxcWdE?=
 =?utf-8?B?VWkwZUZwQnpmSTJZNlFBaE5JMnE1ZXE3TDdpS2pzYjNzb09MMkpZVys1dlRy?=
 =?utf-8?B?cm9DZWVjL05QQ21aTXVQVUcvMnJHeTIxT2NHcFBBVlNxOFErR2lHd1JidW90?=
 =?utf-8?B?ZlRGcFI0eEdZM1RuUHR6cFdmUSs2eUp6VDM4NUpZbjVEcXZYdWZJNC9naVRG?=
 =?utf-8?B?V2xPdkE0dXFnMVk2c2lqTmVWQzAwcWV0MG5sYmZNQ2l4NTlTNzlab0tiekk4?=
 =?utf-8?B?TVJwa3lYSEt5clFzQWVyNk85OWRxZWRuY05RM21TSi9zc2ZybGU5VXJBTXc2?=
 =?utf-8?B?LytLNWdwdEJRZnphM2I2YmxyL3ZlU3k4cVhBaVltOGdILzNrbFhpRjFibWNz?=
 =?utf-8?B?dEpNSFFmNjY3WTNxUStYLzVwY2FKbktCWGZrcGZJY1c3Y3RWNWU1TnhzVVhX?=
 =?utf-8?B?Z1RxSVU2L3NqM25WZUEzUllPTnlIT3loc0JLbUlsdThOSEVONmpySCtoMjhL?=
 =?utf-8?B?S3VnYTMxU1RWc1RPbHIrUlJ6ZitweXlVNFFTSEdIZ2NhSGZFRnA0YTNTRmpa?=
 =?utf-8?B?RzZwWDh4OWhVNnMxY1czVG1FS2UzcEhneEYvQTc2K1hpa2owVzVTQXVCbzZH?=
 =?utf-8?B?N0l1dlRtNEpNTi9aeXhya1R5aXNrRThLZFFXUE5xMk1Vak5sK1FMbVg4c2d3?=
 =?utf-8?B?d0c4SkRmWDMwbVdzMTdEdUNuTjBPNXFGM25ReDk1UUt0cVpESHZuNkQwUnpX?=
 =?utf-8?B?c1IyTzlUQ1dIdlFLNEZsM1NvWURKY2dhNDRxbk1uTjhlcXBHbVI5bVdhNFQx?=
 =?utf-8?B?VmJ6MXpVQWVSbGpHWnhmVmdPUlMrajQxTDc2L3JMZUtMc2lvWEx1VXFicEZF?=
 =?utf-8?B?MEFVVXRic0FvVk81NG50elVjVzlhZW5pTUp5NUsxME1mZFdaZTVqaVB2SSty?=
 =?utf-8?B?SGtsb2FiMXRLWE1jN2JrcFNLVGRKT1h4SVEwem43UTA3MjJnVHp5clBmNHJv?=
 =?utf-8?B?aHJEZFNYUEhZU3VrNGFHR3B5VkFweHpUanBVMUFJcUhtYzc4YlFaWHVRbWd2?=
 =?utf-8?B?bis3THJ6enhCbFVsVEFCdmVrc2lEMzlBemM4bXI5eXQvV2JCWkNXVjBZZUdQ?=
 =?utf-8?B?ZnhQTWxHMWgyK05IZG5STDhPNjVvb2dmRHVkTEUwNWlqNjcra3NYdVV5cXgy?=
 =?utf-8?B?N3RETlgrSGJvQTNIMHowQ0ZRYkxnTEsySkdMZXBhcjFGeVZZUHV2cDRSbEIx?=
 =?utf-8?B?ZmFaQnhOdlBTZndxeTBXSkNjbEZNVnhSN0lWenpXbmtOODltV0JxTmtORFdr?=
 =?utf-8?B?OHhsTHYyeDcxQ3Q1cWJtV0pwSUJoeUVQUzQ0bHJUWGw2ZDh3WTZGa1ZsaUxz?=
 =?utf-8?B?amx6cXVWMlhjcUpwUTB0TndZNWtqeXdUVmdZcjVIK1k0VFRaL2gwUkk2OTlW?=
 =?utf-8?B?SlhmV1Y3TEFYWGVOaXI2NFN2QTZQQzZRZ1R5K3ptaFBDMTVtdFZ6RWd6VHRa?=
 =?utf-8?B?ZVA4NGlNdUtDZkQ2NnR0MnI1UHZrNk5wVS8wcWRMRitZUnNRZkI2TkVrNUFr?=
 =?utf-8?B?NUVySE80b05RTzlVNG95QjZNMHdKS2VQSVpKVzd5Y0VtbDRUYTRDTzM4RUQv?=
 =?utf-8?B?enZSNVgvUEJvQnFlZkhRTktnWVZIdXV6QTFnRlFoQ3lzRDRhb3FYUUprVDNl?=
 =?utf-8?Q?fOogt2I8m6BhSlIo=3D?=
X-OriginatorOrg: advantech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e3ff2f50-7773-4185-1633-08df547f9048
X-MS-Exchange-CrossTenant-AuthSource: TY0PR02MB7150.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:31:36.9408 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: a77d40d9-dcba-4dda-b571-5f18e6da853f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FLaj5tuZ+ywkagjGcPEkq0rS2M28qEvmgVjrqKGt8mog2PYcNAtkDC6nskBBvjiDmlYr12/uhWtn9XpcLX2BD+cbfU+zJsQfDPQoYc1O9Mw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR02MB5911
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a GPIO controller driver for Advantech EIO embedded controllers.
It uses the eio_core PMC interface to communicate with the
embedded controller, reading and writing GPIO registers through PMC
operations. It is designed as a child driver of the eio_core MFD driver
and is automatically probed when the core driver is loaded.

Signed-off-by: Ramiro Oliveira <ramiro.oliveira@advantech.com>
---
 MAINTAINERS             |   1 +
 drivers/gpio/Kconfig    |   6 ++
 drivers/gpio/Makefile   |   1 +
 drivers/gpio/gpio-eio.c | 272 ++++++++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 280 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2e38605883a2..636bf2bff5b9 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -645,6 +645,7 @@ F:	drivers/scsi/advansys.c
 ADVANTECH EIO DRIVER
 M:	Ramiro Oliveira <ramiro.oliveira@advantech.com>
 S:	Maintained
+F:	drivers/gpio/gpio-eio.c
 F:	drivers/mfd/eio_core.c
 F:	include/linux/mfd/eio.h
 
diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
index 20c01eb8a12c..b78ff33d9289 100644
--- a/drivers/gpio/Kconfig
+++ b/drivers/gpio/Kconfig
@@ -335,6 +335,12 @@ config GPIO_DWAPB
 	  Say Y or M here to build support for the Synopsys DesignWare APB
 	  GPIO block.
 
+config GPIO_EIO
+	tristate "Advantech EIO GPIO"
+	depends on MFD_EIO
+	help
+	  Say Y or M to build support for Advantech EIO GPIO block.
+
 config GPIO_EIC_SPRD
 	tristate "Spreadtrum EIC support"
 	depends on ARCH_SPRD || COMPILE_TEST
diff --git a/drivers/gpio/Makefile b/drivers/gpio/Makefile
index 8e9b51717404..363d855bddce 100644
--- a/drivers/gpio/Makefile
+++ b/drivers/gpio/Makefile
@@ -68,6 +68,7 @@ obj-$(CONFIG_GPIO_DLN2)			+= gpio-dln2.o
 obj-$(CONFIG_GPIO_DS4520)		+= gpio-ds4520.o
 obj-$(CONFIG_GPIO_DWAPB)		+= gpio-dwapb.o
 obj-$(CONFIG_GPIO_EIC_SPRD)		+= gpio-eic-sprd.o
+obj-$(CONFIG_GPIO_EIO)			+= gpio-eio.o
 obj-$(CONFIG_GPIO_ELKHARTLAKE)		+= gpio-elkhartlake.o
 obj-$(CONFIG_GPIO_EM)			+= gpio-em.o
 obj-$(CONFIG_GPIO_EN7523)		+= gpio-en7523.o
diff --git a/drivers/gpio/gpio-eio.c b/drivers/gpio/gpio-eio.c
new file mode 100644
index 000000000000..3681f11fc744
--- /dev/null
+++ b/drivers/gpio/gpio-eio.c
@@ -0,0 +1,272 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * GPIO driver for Advantech EIO Embedded controller.
+ *
+ * Copyright (C) 2025 Advantech Corporation. All rights reserved.
+ */
+
+#include <linux/errno.h>
+#include <linux/gpio/driver.h>
+#include <linux/mfd/core.h>
+#include <linux/mfd/eio.h>
+#include <linux/module.h>
+
+#define EIO_GPIO_MAX_PINS	48
+#define EIO_GPIO_WRITE		0x18
+#define EIO_GPIO_READ		0x19
+
+#define EIO_GPIO_DIR_IN 0
+#define EIO_GPIO_DIR_OUT 1
+
+#define EIO_GPIO_DEV_AVAILABLE BIT(0)
+
+
+struct eio_gpio_dev {
+	unsigned long avail;
+	int max;
+	struct gpio_chip chip;
+	struct device *dev;
+};
+
+static struct {
+	int size;
+	bool write;
+} eio_gpio_ctrl_param[] = {
+	{ 0x01, false }, { 0x00, false }, { 0x00, false }, { 0x02, false },
+	{ 0x01, false }, { 0x00, false }, { 0x00, false }, { 0x00, false },
+	{ 0x00, false }, { 0x00, false }, { 0x00, false }, { 0x00, false },
+	{ 0x00, false }, { 0x00, false }, { 0x00, false }, { 0x00, false },
+	{ 0x01, true  }, { 0x01, true  }, { 0x02, true  }, { 0x02, true  },
+	{ 0x02, false }, { 0x10, false }
+};
+
+enum gpio_ctrl {
+	EIO_GPIO_STATUS = 0x0,
+	EIO_GPIO_GROUP_AVAIL = 0x3,
+	EIO_GPIO_ERROR = 0x04,
+	EIO_GPIO_PIN_DIR = 0x10,
+	EIO_GPIO_PIN_LEVEL = 0x11,
+	EIO_GPIO_GROUP_DIR = 0x12,
+	EIO_GPIO_GROUP_LEVEL = 0x13,
+	EIO_GPIO_MAPPING = 0x14,
+	EIO_GPIO_NAME = 0x15
+};
+
+static struct {
+	int group;
+	int port;
+} group_map[] = {
+	{ 0, 0 }, { 0, 1 },
+	{ 1, 0 }, { 1, 1 },
+	{ 2, 0 }, { 2, 1 },
+	{ 3, 0 }, { 3, 1 },
+	{ 3, 2 }, { 3, 3 },
+	{ 3, 4 }, { 3, 5 },
+	{ 3, 6 }, { 3, 7 }
+};
+
+static int pmc_write(struct device *mfd_dev, u8 ctrl, u8 dev_id, void *data)
+{
+	struct pmc_op op = {
+		 .cmd       = EIO_GPIO_WRITE,
+		 .control   = ctrl,
+		 .device_id = dev_id,
+		 .payload   = (u8 *)data,
+	};
+
+	if (ctrl >= ARRAY_SIZE(eio_gpio_ctrl_param))
+		return -EINVAL;
+
+	if (!eio_gpio_ctrl_param[ctrl].write)
+		return -EINVAL;
+
+	op.size = eio_gpio_ctrl_param[ctrl].size;
+
+	return eio_core_pmc_operation(mfd_dev, &op);
+}
+
+static int pmc_read(struct device *mfd_dev, u8 ctrl, u8 dev_id, void *data)
+{
+	struct pmc_op op = {
+		 .cmd       = EIO_GPIO_READ,
+		 .control   = ctrl,
+		 .device_id = dev_id,
+		 .payload   = (u8 *)data,
+	};
+
+	if (ctrl >= ARRAY_SIZE(eio_gpio_ctrl_param))
+		return -EINVAL;
+
+	op.size = eio_gpio_ctrl_param[ctrl].size;
+
+	return eio_core_pmc_operation(mfd_dev, &op);
+}
+
+static int get_dir(struct gpio_chip *chip, unsigned int offset)
+{
+	u8 dir;
+	int ret;
+
+	ret = pmc_read(chip->parent, EIO_GPIO_PIN_DIR, offset, &dir);
+	if (ret)
+		return ret;
+
+	return dir ? GPIO_LINE_DIRECTION_OUT : GPIO_LINE_DIRECTION_IN;
+}
+
+static int dir_input(struct gpio_chip *chip, unsigned int offset)
+{
+	u8 dir = EIO_GPIO_DIR_IN;
+
+	return pmc_write(chip->parent, EIO_GPIO_PIN_DIR, offset, &dir);
+}
+
+static int dir_output(struct gpio_chip *chip, unsigned int offset, int value)
+{
+	int ret;
+	u8 dir = EIO_GPIO_DIR_OUT;
+	u8 val = value;
+
+	ret = pmc_write(chip->parent, EIO_GPIO_PIN_DIR, offset, &dir);
+	if (ret)
+		return ret;
+
+	return pmc_write(chip->parent, EIO_GPIO_PIN_LEVEL, offset, &val);
+}
+
+static int gpio_get(struct gpio_chip *chip, unsigned int offset)
+{
+	u8 level;
+	int ret;
+
+	ret = pmc_read(chip->parent, EIO_GPIO_PIN_LEVEL, offset, &level);
+	if (ret)
+		return ret;
+
+	return !(!(level));
+}
+
+static int gpio_set(struct gpio_chip *chip, unsigned int offset, int value)
+{
+	u8 val = value;
+
+	return pmc_write(chip->parent, EIO_GPIO_PIN_LEVEL, offset, &val);
+}
+
+static int eio_gpio_init_valid_mask(struct gpio_chip *chip, unsigned long *valid_mask,
+		unsigned int n_gpios)
+{
+	struct eio_gpio_dev *eio_gpio = gpiochip_get_data(chip);
+	*valid_mask = eio_gpio->avail;
+
+	return 0;
+}
+
+static int check_gpio_dev_available(struct device *dev)
+{
+	u8  data;
+	int ret;
+
+	ret = pmc_read(dev, EIO_GPIO_STATUS, 0, &data);
+	if (ret)
+		return ret;
+
+	if (!(data & EIO_GPIO_DEV_AVAILABLE))
+		return -ENODEV;
+
+	return 0;
+}
+
+static int check_pin(struct device *dev, int pin)
+{
+	int bit, group, ret;
+	u16 data;
+
+	/* Get pin mapping */
+	ret = pmc_read(dev, EIO_GPIO_MAPPING, pin, &data);
+	if (ret)
+		return ret;
+
+	if ((data & 0xFF) >= ARRAY_SIZE(group_map))
+		return -EINVAL;
+
+	group = group_map[data & 0xFF].group;
+	bit   = data >> 8;
+
+	/* Check mapped pin */
+	ret = pmc_read(dev, EIO_GPIO_GROUP_AVAIL, group, &data);
+	if (ret)
+		return ret;
+
+	return data & BIT_ULL(bit) ? 0 : -EOPNOTSUPP;
+}
+
+static int gpio_init(struct device *mfd, struct eio_gpio_dev *eio_gpio)
+{
+	int ret, i;
+
+	ret = check_gpio_dev_available(mfd);
+	if (ret)
+		return dev_err_probe(eio_gpio->dev, ret, "GPIO device not available");
+
+	eio_gpio->avail = 0;
+
+	for (i = 0 ; i < EIO_GPIO_MAX_PINS ; i++) {
+		ret = check_pin(mfd, i);
+		if (ret)
+			continue;
+
+		eio_gpio->avail |= BIT(i);
+		eio_gpio->max = i + 1;
+	}
+
+	return eio_gpio->max ? 0 : -EOPNOTSUPP;
+}
+
+static int gpio_probe(struct platform_device *pdev)
+{
+	int ret;
+	struct device *dev = &pdev->dev;
+	struct eio_gpio_dev *eio_gpio;
+	struct eio_dev *eio_dev = dev_get_drvdata(dev->parent);
+
+	if (!eio_dev)
+		return -ENODEV;
+
+	eio_gpio = devm_kzalloc(dev, sizeof(*eio_gpio), GFP_KERNEL);
+	if (!eio_gpio)
+		return -ENOMEM;
+
+	eio_gpio->dev = dev;
+
+	ret = (gpio_init(dev->parent, eio_gpio));
+	if (ret)
+		return ret;
+
+	eio_gpio->chip.parent = dev->parent;
+	eio_gpio->chip.ngpio = eio_gpio->max;
+	eio_gpio->chip.label = KBUILD_MODNAME;
+	eio_gpio->chip.owner = THIS_MODULE;
+	eio_gpio->chip.direction_input = dir_input;
+	eio_gpio->chip.get = gpio_get;
+	eio_gpio->chip.direction_output = dir_output;
+	eio_gpio->chip.set = gpio_set;
+	eio_gpio->chip.get_direction = get_dir;
+	eio_gpio->chip.base = -1;
+	eio_gpio->chip.can_sleep = true;
+	eio_gpio->chip.init_valid_mask = eio_gpio_init_valid_mask;
+
+	return devm_gpiochip_add_data(dev, &eio_gpio->chip, eio_gpio);
+}
+
+static struct platform_driver gpio_driver = {
+	.probe  = gpio_probe,
+	.driver = { .name = KBUILD_MODNAME, },
+};
+
+module_platform_driver(gpio_driver);
+
+MODULE_AUTHOR("Wenkai Chung <wenkai.chung@advantech.com.tw>");
+MODULE_AUTHOR("Ramiro Oliveira <ramiro.oliveira@advantech.com>");
+MODULE_DESCRIPTION("GPIO driver for Advantech EIO embedded controller");
+MODULE_LICENSE("GPL");

-- 
2.43.0

