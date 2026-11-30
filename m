Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A63606A32C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tOzVJoG+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 316EA10F447;
	Mon, 30 Nov 2026 20:21:24 +0000 (UTC)
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazon11010040.outbound.protection.outlook.com [52.101.84.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 662C910F447
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 20:21:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dtBqSYG0C7jwteTlnt71SS55Tpbqqveqs8lXMaV4Y+jLGIiLRWHWxpzELpHIbx3+IFESt7SET0vgEcxRQO3SDsXbDbZIF8kvltyyjv8C3S5w07+oWM6E8Q/T7dIkc6kXDQbeUTXKS1chXqJpcVpAqQgpWkYEOOq24rfRGV1KfOpLjaiYPSbMI7fnYOdT4qlaV/sLzNK+aAeZCtveJhqM3X5U7QdpnaOYGLyOMLgGRFp1fBmIHt2AS5Aoki4pC0OE5G7jcrmOLe4jSUz5p9qHaZseKc2N0D0eFGS1pc+tftJGeymfKYDsYtKO6HT8SCE5xRDiug84xR1NWjVrvYJWjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C2cBUncvO+7q6oZ7jsPDMaBrLLFcZYdGEymOfjZr9qA=;
 b=x4rkFTBJn7BtqNnHXraSfYkrOEX9CitQtDFcc/2P6J79eQ3r0OREr/FgKksNWdZrlWAjnP4SUCLB0AY1mu7dfE7rtVbhxkRd/mfUywWciEfN/ji85MofbeMBonjeSDCmXeqQVjbu/eIS5IrX63McGpTH/UbxITqo4e1m+fOHEiQMcmat8VtaIQ2J/r4q73mfuXPijXaccNaFytxsg+xV6RKpNmYdqFV8357JqIwAjKI/yL4HvK4Ra6GvF1PgXWPgDEC8y3udcbUvci4r3tJ6fcmPrSNJO+01tQDdkg2snOqU7akuaZMX4WiR/s5CsDldbLOFHPglztYUO+yTV8SMKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C2cBUncvO+7q6oZ7jsPDMaBrLLFcZYdGEymOfjZr9qA=;
 b=tOzVJoG+pQSZPoT6M7gk7MHLwR1ad59PxboeKGtIPOE/nF9X2gRQWyOXZ12WT/ckoS194oE5IQwDwWovesRjTVUs4jk29LISsDvdV30BvJiiJYMx16fJlpLC+XiHLR0wNjSusL4MAOHgvnpSVlJMuMrNTnB9vVyCiXkZigbdxdxsUhQcR+znJQ+Ga5uU/TV1gikG6pJzSda9BxAYzsljDW6o06sotB57qCVqrxhSvuJWgaCcSHy3mzK9PnDJAXPHgVkCnawqsbkOyFoby66ubHc1OLscDFSK1R+ylVWV7HfNp3Re4ATrzLBdVOWe/OxmZOUXoLVi/X8Jo73jOQpoxg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GVXPR04MB9832.eurprd04.prod.outlook.com (2603:10a6:150:119::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 20:21:14 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 20:21:14 +0000
Date: Mon, 30 Nov 2026 14:21:06 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Andreas Kemnade <andreas@kemnade.info>, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org, lee@kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: leds: backlight: Add Awinic AW99703
 backlight
Message-ID: <aw3asj_cXdySFCet@SMW015318>
References: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
 <20261130-bl-aw99703-upstr-v1-1-986a15505ad7@kemnade.info>
 <sashiko-outbox-241903@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-241903@kernel.org>
X-ClientProxiedBy: PH8P223CA0025.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:510:2db::13) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GVXPR04MB9832:EE_
X-MS-Office365-Filtering-Correlation-Id: aef6ada7-ebc4-4953-64e8-08df4f1f7b62
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|19092799006|7416014|376014|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021135927099003|10067099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: FIWd2Fc4+atHW+q6glf501kRiznaBWJIfMUGBwJVeaNW6B4goulCFGuBmIcYcvyfLhGvvV0goxphmXMvSix4BZ65JqSnGl8xCHJx5SOBLViYxPOub3MFFgayuBbtpi03/wUTAJ3mT7ErcLD3obhft0r1f+0wpGRNcRZ/h1mzj0jmFuLxUvYDfrVwQHuw4/CfsCXJOfO7jSYz0JqzhK24zcAKvPKf/i61QLiOYZIClYjEW0GZoz3ZYwn7ftBjSQO29lmbESGLDNGr6kDVIljJEPvoqEu/4LcZrM7usZiMSdkCtKWJ1hgQP/cF8xGwMomzQePhn1Op3BwztrqofEjbzkpO9ZtjQOj6Zl/1pO0ss5LCtJagb4ZU0qP9eZo7sUXOxRsU6qXTWCEVAiYf5TIyA8XIqPRheMUAcn2syVcxhKc+9yjdnOmfCPyJoCnFyqiMh8+z84RbcjgLgFimEJC8vdSiuCx1SUy8cY8rdRMlk3rPrkk3r50nSWknNEvaCw9w80O0fg+ymtXUuruLI1hRn3rF6MCMGvIM4wyEosCFoOfZ005WlOGKom/dZuB2DjeW4QYz0gcnZ1ygRbK5jEuBEV6YXdjc/0z/s9jvvonih/4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MI3PR04MB12438.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(7416014)(376014)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021135927099003)(10067099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?ZFXnKuX1GytBpgmuoV8WISMOPmAT4CbaQ2p7hygMzSfu3aEDYObQQHYnYP?=
 =?iso-8859-1?Q?4htg6lPYb+wfOoYYZXut7ul5XsBh2nyV/IgWzUEU5DrqEwj8M9cfhaNo4P?=
 =?iso-8859-1?Q?IY0KK3+VlShjyz1RawTzeZ/T/v2kr5g7Lyvkd5PU6feM0rtDqhRXdEV6FK?=
 =?iso-8859-1?Q?M34ns4oTzc4sj05QPw9BNoeyET4e9aUdsBpU3VWJ6TQ+8UDaRjfXH+DtuQ?=
 =?iso-8859-1?Q?CssNtMc/nCyRC+mOwWi9j0RxFBDrrovo1SRKgEvWZX1OKKFk8YON/ZHQCn?=
 =?iso-8859-1?Q?DcbgivPLj65fuW5WBqoMHVQCyXxC1F527QbvhXftJNcr9c5Fd56mKzkesG?=
 =?iso-8859-1?Q?yl+Bqfaq3aKWL3VA9ZiQmgKu6H0iSYdwkGh+HJyb6PjaAqfusXQB77h/5m?=
 =?iso-8859-1?Q?Av+0G5/skJ4QeqtmqulGn8CE6VMd9xAo0wn1M5NMoD2Souv+eQr/ZF7K/6?=
 =?iso-8859-1?Q?CAsfMIQAnEFZ1rC273/y2sZ1gMerFaaaEoU8X6/Rev97wIcLO7mxFRJWZF?=
 =?iso-8859-1?Q?SrIWgnGA7aSYsxv9zCXKZPrG4/dTUhy2Ahu0/x3aJjbwDMuiAEFCMha6DD?=
 =?iso-8859-1?Q?2Hl20Pn10dCWgllG118RCltfPlSghVUdNIymIfsnY6j8EDHWgN0hjqlhQH?=
 =?iso-8859-1?Q?NMUjEUm+3gmprTCbxQ1olJRdoukJF8Bs8qP1yKzbZ0LAbIfRf2YFwJYtqk?=
 =?iso-8859-1?Q?oRYQ1z3cw6ewgz3SRdRi965SzJ2tR7yOIFbyjPPzhiQ1VlEbx4cV9JzqpM?=
 =?iso-8859-1?Q?YIWrrhXQnf72g5qByu7dzT5lH8PbGpKMyl7IFaD8BFRhaWclc+xaeDxWRn?=
 =?iso-8859-1?Q?5Rhgv+fU401jNJOs36hJndIXKPDPAltXGjXetAJa8B6CSIHeuP0D4tCQmg?=
 =?iso-8859-1?Q?EAB5vGtObMW+6EqRsQrirtA4ZeSX8E6oYqRaxYvd4WiORtRDRT+BP7xlol?=
 =?iso-8859-1?Q?vbfLYUmsqm/HuiUy1Lmlnl6z/MpY4h6QGnSL/S7C0nIqPTcFACm2u2Z7p4?=
 =?iso-8859-1?Q?SwDMo5SnavvXIjtAAgwYvpbsOiUxi6Dnqn4BJPO7amZKdbRhxv2Fh+IzBy?=
 =?iso-8859-1?Q?4H7EJNdhHQUTT0/5aJHFiJdMyk9TT1unSjiR6nIsUr4EF1YblrXYSIFo6A?=
 =?iso-8859-1?Q?QeJ8hCZnmc3S1AwvxMVPNyRJjiOgJTJSM8N2kF07KY3VLCTJAE99tmrZAY?=
 =?iso-8859-1?Q?QPtTWdQJC0Fx1e69ac+hmChXT7B2cxqTwNuzQgRH3pFgsxHmYjhiTbhFqE?=
 =?iso-8859-1?Q?inZ/l6FtpU9jPUA573l6ChlD8iqmJZJMjJRNAPQwkHHSD/EYAhZTvQQ9gA?=
 =?iso-8859-1?Q?jBqOoY46HsYsstz8FKH6xAYrHkz371+g33bMEwAn0kN+DVKojWfHKXMSop?=
 =?iso-8859-1?Q?6cOGR7KhfyJAtHT3uSF5bfEELAyg5m+IQ0Raasf09ammS3tpTTenDehQ4q?=
 =?iso-8859-1?Q?pe0Knp9Q+tPsiSulOIuA5kLUE8eJaXUuL0PNpEYDeavv5DzhXpiCiZdn83?=
 =?iso-8859-1?Q?BhiogN8KEluPPRVvG7IAIdnh8Zhzlmaj4JPnpdDaHCeX6FtD1wiBbI8LoX?=
 =?iso-8859-1?Q?Ki3ZR8/9LrLQ0N8W32xlYMNiQuqCWrnbHie0qbQCvMZbEw0/c2ouWeYhMX?=
 =?iso-8859-1?Q?XRTWOlfy06trqloSt0A+6vx7b+Zxv0/ESHI/BAmMGlOBJv3X+tfozj+XgI?=
 =?iso-8859-1?Q?gdjpWc/ItkedHgEbipbi7kDPtVGcs+t9ihqLglEulh/d1eyqoLEHjPpoi4?=
 =?iso-8859-1?Q?86nDzWUP4SQl5ONDUk6AJWor6nR4EBQ6gTjwizaEmFG0fahDhR6QPWCNjO?=
 =?iso-8859-1?Q?R1V5bY+GbmpTwVW5DpzMWEwgEybT4GD7kPuxE1gwexQ7s5BgqMx0?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aef6ada7-ebc4-4953-64e8-08df4f1f7b62
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 20:21:14.4409 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tromfITi0tgaRnPYzr7pvbhwGVhEsSM06gjViR8p5kBxKmxupUs5e7IgDbzy7YEjLJcxXB/tgf0ckKe1LvyRTcE/FYxgJaBKwDB2OwlkmGr6lh3Uw6NHJ9pfH3fvWAts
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 07:16:06PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] dt-bindings: leds: backlight: aw99703: invalid default for
>   awinic,ovp-microvolt
> - [Medium] dt-bindings: leds: backlight: aw99703: typo 34000000 in
>   awinic,ocp-microamp enum
> --
>
> commit 58bb4029f54ecea50b107838df2d9b077b16d4f3
> Author: Andreas Kemnade <andreas@kemnade.info>
>
> dt-bindings: leds: backlight: Add Awinic AW99703 backlight
>
> This commit adds the Device Tree binding schema for the Awinic AW99703
> 3-channel WLED backlight driver.
>
> > diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
> > new file mode 100644
> > index 0000000000000..74214a1760622
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
> > @@ -0,0 +1,96 @@
>
> [ ... ]
>
> > +  awinic,ovp-microvolt:
> > +    enum: [ 17500000, 24000000, 31000000, 38000000, 41500000 ]
> > +    default: 38000
>
> [Severity: Medium]
> Should the default for awinic,ovp-microvolt be 38000000 instead of 38000?
> 38000 is not in the enum list and causes dt_binding_check to fail.  This
> vendor property is also missing a description field.

Make sense. please fix it.

>
> > +
> > +  awinic,ocp-microamp:
> > +    enum: [ 900000, 1800000, 2700000, 34000000 ]
> > +    default: 2700000
>
> [Severity: Medium]
> Should the fourth enum value for awinic,ocp-microamp be 3400000 (3.4 A)
> instead of 34000000 (34 A)?  The driver expects 3400000, so a board DT

make sense

Frank

> using 3.4 A will either fail dtbs_check with 3400000 or fail to probe
> with -EINVAL if set to 34000000.  This vendor property is also missing a
> description field.
>
> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info?part=1
