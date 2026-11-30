Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7AC606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=mnTHvcGb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C003D10F43A;
	Mon, 30 Nov 2026 20:19:20 +0000 (UTC)
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazon11012068.outbound.protection.outlook.com [52.101.66.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EEAEF10F43A
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 20:19:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n8MB64ZtNKl22+e/2Oq1+RpXE+3uAbgrR/9Egojfv5HWLY7SeivVr6dM7j/uYdFQQpjQFVsjccvl3+fRMu2BjgPE3UlB2RFH8MKJalGzYZ5EjH2joOpSYK1ZLD9/lvMmD7u2S4ncEZRo9w93B8kyytBQSLDqo9UyZbnT1QST4mNFXfJ/j1ZJ5dgutlDqrn8P80lQjW7STuqMX3qWgXYHvj4cMydIHp976A17rCO+OW8N0zcTO2AG1BPqr7P++DAtTPZyWOKEU1YutThlQxlrBWtA/7DLhW2LlX7sWH7XhZmobXzBMylxu3Df3TAtF42Cp5VLF9kuOYdN/Lh8ZNxRSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EZ5mBI28wo4/GFtu8Ulg3PVOiiavIj4C0GMz6C/nKpQ=;
 b=UQfmr0F0qXKf8DXCowU9o6X4L/pOknHB6yyDVVJMTuLAFT1MoUPP6Ko3a6BxIzIehsAjgwjOolpTD2jxDg/X2Tffmtui3nrgK2ZVMsxxo8DnLYMXqffvDwtFu+v0zQMUcd2LR3BCY6mmycY2PuUfLBR29+VucuEo4MNotBWFlWiSfEJeaSyEnThL9dSJlaPzG+Ynue/O6zqcke/YUtD2GZFRayA3ERt+S1dxyr4Zx+Br0vOPGRW91xxggg0L4DxVBRplc76j8/K2RmcPLZSIdyRhsEfDC8sc/z0n884DHJT1M55WJQgvGL6N72IXkwkZBT5VnQU0unOM2wVott8eFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EZ5mBI28wo4/GFtu8Ulg3PVOiiavIj4C0GMz6C/nKpQ=;
 b=mnTHvcGb2VYWzpgaFJVU27WTVuolltYEtXPqkmzmUY9+6UTr6KO8c6bUmCANjhij4c2xTU8wCI1RGoPTbapCNfVioOv++rLsEnK/+lWjXKXiKf2icJTOy8PGV1nU48gnKSJNWIrniT+Ki2sn+Yz9NheI9wdxSI6WBV3MkyUtr1XVd5jpyWIeHGL+3oMCNe0dR02JCk181gPeWTohc7fDhuG39zysGf8yplGD7tdwxGfxsX+8c3Lw8j3eGTXTnO3xRKpde24yJL4bHF4mlaccrSQ3bdJUg1AQPJc8G7yPegAh5fP43v99LwGX1Ebyc9ESxwr4oioInWD/YUfTkthmAA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GVXPR04MB9832.eurprd04.prod.outlook.com (2603:10a6:150:119::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 20:19:08 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 20:19:08 +0000
Date: Mon, 30 Nov 2026 14:18:59 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Andreas Kemnade <andreas@kemnade.info>, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org, lee@kernel.org
Subject: Re: [PATCH 2/4] video: backlight: Add Awinic AW99703
Message-ID: <aw3aMx2A5I7o79m2@SMW015318>
References: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
 <20261130-bl-aw99703-upstr-v1-2-986a15505ad7@kemnade.info>
 <sashiko-outbox-241908@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-241908@kernel.org>
X-ClientProxiedBy: PH5P222CA0009.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:34b::14) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GVXPR04MB9832:EE_
X-MS-Office365-Filtering-Correlation-Id: 823ad493-1e5c-4cb4-883c-08df4f1f308e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|19092799006|7416014|376014|56012099006|261028144727099003|261026140227099003|261022105027099003|10067099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: rxjzLJn7bvL7jbXGGzQv0BVc/NBYkzD5vUYb40ERLRSgneig8OUAeC1VLhoLjABpe6JqoolfD0wNDL1v9CpiaX0OqNVYZLdrS6oy+cTxx7Ft4JKGTaHdYLUBbZQ3UIazkAqBvLYmSkSFe8VQgahaVpjw5wnp/VHQifqbo7jIfOiLfc/LSHoT/AnB7pNepLlCP8kS9QCW4I2aw/8WPRAeuc4loJxKBuHP/v2U4NbNheWohKWP1q8szvT92owY9WRUkkEEHGalqOnEkH7JjqGq9O4JU6aTBD1yIHPxnwX9iE/CsuFTmLNH3b5jmAgBPrCrVtSFSQjkBLQ7/DDJmJGKDM1QP60rhrTcQOcbyLCkU8kbWhrLVPzILSpm4QBn0vNmcBwJ64fRxe/7Ng3J2L52reL82fDXMfyKP23ji/rXQjMKdWArJLDvfhaxan7bdfvemZOJC+9oH5Mi/EneVgmplRDhXVKGVU3T3FtxPImbBiTo4aOG3uG477Xm2PPjlNWDqb/RgxiWWQDNhyqT96sEGKM+thhOHvw2zRAWb0+sRm73QqhBSyga+sM3X6s/WhoZeNJUYG6xdQBjU2i+rh0JZEBO997DOMCyymBCv/wPempPpFNMJ0IzwBVhYWOZLAbJ1y+mqItbZzj7XBHluIypnGPe/gee7doSJ0wy8a69Q1A=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MI3PR04MB12438.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(7416014)(376014)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(10067099003)(22082099003)(18002099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?k9nXcTf8Uaj79lDgPkW6+Sj2lYQsyfEQW201LFK2aDcbzD6X5s6LtX+YNrIg?=
 =?us-ascii?Q?ZW9eN8QslWu6ziXIchH6LKH5OsFyHkcfhzEYLQWp4bdcvrocoCMPbQOVZDOV?=
 =?us-ascii?Q?LTrO0+QVltauSKryILB+JMev2gM4C5l96vO0p7Boa5HCw0Y8EnZlwMsFzAPz?=
 =?us-ascii?Q?spBzs2uQtrBmp2aWlB92CqCOOw3D9dcWNWbCx1gLNzioF0ROcCzls4ifWbH0?=
 =?us-ascii?Q?q6xQKNj0STXD18V5RvSHG5lHGMHfRv/DsQIuz9Z5xPR5vCRXvzOxAmLrUJPV?=
 =?us-ascii?Q?4LCcT6jJRSHFOFtHkeQ6D8FylTK0GGtgrOfmx/b0etCxVxErAdjvq1MgiZQA?=
 =?us-ascii?Q?GrgNeASiSZhtQdUcTtUodgwTo0ATzYjt2HL6Z//lEdLaBYmYz/wWMrT+wC9Z?=
 =?us-ascii?Q?lTD7vHAtOcdlS66e7PFMgoym3sjtTpIJfCFjYpNef+Ahgyvp5jhNZ+d4rd0k?=
 =?us-ascii?Q?RX3BueqoFXAwQPhtlZ+eNmK2bI11Z2bX4HLKlqujMFod0rmT9m/VnWK0muXi?=
 =?us-ascii?Q?XvYyHB84Xw/IYuE1FeRxxXfHJIuzLW1AVm3r+STmC17Obo3cvAlKw5CfjriE?=
 =?us-ascii?Q?BN5c0md0J0PTydvz3dNWVDpgQeWdCo/Po6ZrnA8mdOSMkP6E3eDbE1ebpw0/?=
 =?us-ascii?Q?mMy/JBaSP4fjchl1JV3a4vzMLpZ5n9+pSzhHFyKT/R5AbtoBBnHUO15OLGx1?=
 =?us-ascii?Q?c03Mn6FrE++tmjEFFse/Lj96hdBkRzv2jFV/HHnNqsnaHLsgE7GwozZG59CI?=
 =?us-ascii?Q?1UVPdW1tp7zJtSQwjylpiLbNonFBq2MyX+mP638rPBTUFILG2D/6qQX5tUZd?=
 =?us-ascii?Q?sKjM5t0WjDSHh3H/OOSGZzJB0ct1aOShyERGK//jBYvWcme5Me52+lJB7aHR?=
 =?us-ascii?Q?eycyHSTvN31IAqFcbj8Lu/gbA15hmwBk+P0mu1H8u2M5WxCI0pw9rgtSWZwQ?=
 =?us-ascii?Q?IIs43UGLGChn8v4Vb8Vmu9lVTDKMStkn/VdYcrzhzCmwpTTdZ+4j7ynQnEE6?=
 =?us-ascii?Q?rH5qslBFZinfieKuh4sMH0MHhz/YZgVkXo3d6he0xg9SdtpAQ28lQIMRrWS5?=
 =?us-ascii?Q?8ZfSuUsG8qIXc+r0RnwIXuVNRqtPt49e9wqZk2bjx/kDTNCwra3Fo8zbk+AS?=
 =?us-ascii?Q?eTCC28f3vI6Czo5gVHANFwuLA0rGkaGtXlzJy1PwTwoPjiAZ5llT+YOtBhzS?=
 =?us-ascii?Q?z9GhFej5casaZZXRYOywUNnLloLozU+cjcKiUcTzTQaPmBftfdIvdmMc08EM?=
 =?us-ascii?Q?3jgayOrrsXnF0r043LVSbAEABAh7K9nJ6lU8aLxxlU5jnvy0/H3Pd+IqZHU7?=
 =?us-ascii?Q?xcYD3ce5nT3OnCzMn1yIKWTzVTeOeNUk5Aq9Sztm3pqtpiICSJNnMyFX+c86?=
 =?us-ascii?Q?InDOU8H2+g7kECG/PrhmfjXGTdPHP6CR1ujE/rnFKuzHjaog4zdDL0o5XbWV?=
 =?us-ascii?Q?9I6s0PrfOxl++54FZ806bkSYTqtavJe8sqcaatkz66ieXfX49+prlqVRoIkL?=
 =?us-ascii?Q?lTIzv9M2fsZeH21uRwLVroJMTmUW7Nl0uHDd/bHFOz7xrUypGLzw2XFunZ6D?=
 =?us-ascii?Q?t1/mgKGv8trt6DBCGcSv9KZohHKZG902D4ZEy9/daUIQg4CofWU4/NknI1fW?=
 =?us-ascii?Q?jcZERuPl4AqbBHev49q8m8BF4oqHLHMohm7ykXbQHh6JmTGVW5AYVhUsvtrL?=
 =?us-ascii?Q?ZGDox1fONL81aufr5U/o3a9c6XbOFSjyxBgtnrnhHPF1TwzjVYGlop7h4s8/?=
 =?us-ascii?Q?zGLccy5VoM2r95DcIANTL067YUOsZNzUJDEh8l+asQYkNEbwxyVy?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 823ad493-1e5c-4cb4-883c-08df4f1f308e
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 20:19:08.9124 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fw4mfEluZ2FnH7l0O47gdEQW/dM4fPVchm236cQXREHaDGfhmnjM6FcXq26lTCdaag7VutmN+zNTu/rZAie4hcQ/6wdR7fzbLBTjSsV14wwsA8291tVZNLR8LK1w7zue
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB9832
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 07:24:56PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 11 potential
> issues to consider:
> - [High] backlight: aw99703: wrong pointer in PTR_ERR() in
>   aw99703_probe()
> - [Medium] backlight: aw99703: extra zero typo in ovp_level_vals[] table
> - [Medium] backlight: aw99703: unchecked aw99703_get_dt_data() in
>   aw99703_probe()
> - [Medium] backlight: aw99703: error code overwritten in runtime PM
>   rollback paths
> - [Medium] backlight: aw99703: ignored error returns in init, resume,
>   and brightness
> - [Medium] backlight: aw99703: I2C access while suspended in
>   aw99703_set_brightness()
> - [Medium] backlight: aw99703: PM state desync and unlocked resume in
>   aw99703_set_brightness()
> - [Medium] backlight: aw99703: leaked PM and vin regulator enable on
>   active driver unbind
> - [Medium] backlight: aw99703: SET_RUNTIME_PM_OPS() without pm_ptr()
>   breaks !CONFIG_PM
> - [Low] backlight: aw99703: recursive standby write in
>   aw99703_set_brightness() on resume
> - [Low] backlight: aw99703: positional i2c_device_id initializer and
>   dead struct fields
> --

Please these issues

Frank
