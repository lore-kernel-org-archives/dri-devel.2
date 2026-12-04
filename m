Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A76606A32D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=hh9YtRIg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CAEAB10E668;
	Fri,  4 Dec 2026 09:59:05 +0000 (UTC)
Received: from OS0P286CU010.outbound.protection.outlook.com
 (mail-japanwestazon11011057.outbound.protection.outlook.com [40.107.74.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4607A10E668
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 09:59:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OaPcXbxVpR1DRPnuu04gR/qQrlpOFS78Yeiz1KUiH3keeVkoaeg4dp43oeuQ9O2lQry7W32iLgGfng/5blc7s0pOvr7xlykEzJ55Itk/Xhh99QBC03ZjoiecS03FiOBByccp23/Osd1C6X7TJvxsiYEa1ENwG4E/fdio7QJ9Ku0vIueT4V3AOfyjWf3K2o67MB4Pn+0xhX0g53pTSuKcFv+thOcc158KD+NwLGxKyWWkj94n2osY2Y4I59xbmvKohd55FF94MtTSefFtdxH2R1JyA0dV6pU//pAEvq8g57mjdg1EWrwYm64yZ5gdxJhjEmZpTSYiTekBcOsobSKAjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d8/pBhBarwdkYh2lFO4/JZuAYWTfXOfCkkLHEMaRUik=;
 b=gjSualz32v/sBR2cM5XSMubkCiSbi2iXyJIG46G3t2s9zaJql9mW6vmaACUsQCwavWl1V22Ne4/lq2rcaNe/8ataMMevAHgu9zfa1sDe4vARKzI1SDpF41cpn4Oujw3JrbXwf+f4iu/ylRU7PQNjowbANxaVd3Z/wb7wsybBNI8E75Meem/PQCXcALryju8W/mszttLhVR7r/oScrbnqTFBOW+tpGrB8dValCLeA0zacwKSI2H0ZhHciXZba5O2cWiTcaMPWsuz6gp4LKTQbOoudeZ6qksX1aCXnROmxIuS8sfcWr8RvCPyAKulIAD0g37/xab4G6csrgm3AdYCpug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d8/pBhBarwdkYh2lFO4/JZuAYWTfXOfCkkLHEMaRUik=;
 b=hh9YtRIgm5ccxJVFFwWbRL69LAo60jtB1QBdLKhcBrseOiroiDViejF5b8792bFE8RHFqdCPmhWsx4QZU57d8XHt9QbGm9udUKryFOo3KJfi7Fb56/FRWDtXnnbYl8ghYBI8kXzYwMndE8hIvr9Gz6+Ffh+glHfK7Qdf1yyqLgs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by OS9PR01MB17480.jpnprd01.prod.outlook.com
 (2603:1096:604:44d::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 09:58:56 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 09:58:56 +0000
Date: Fri, 4 Dec 2026 10:58:36 +0100
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Biju Das <biju.das.jz@bp.renesas.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Prabhakar <prabhakar.csengg+renesas@gmail.com>,
 Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: Re: [PATCH 0/4] clk/drm: renesas: Improve RZ/V2H(P) MIPI DSI PLL
 parameter selection
Message-ID: <axKOzHdCMC3_omj7@tom-desktop>
References: <20261103172057.617203-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261103172057.617203-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-ClientProxiedBy: FR4P281CA0445.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c6::18) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|OS9PR01MB17480:EE_
X-MS-Office365-Filtering-Correlation-Id: 7dc54f6d-dec9-47b1-433d-08df51ed359f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|376014|7416014|366016|1800799024|23010399003|11063799006|261009223027099003|22082099003|18002099003|3023799007|56012099006|261022075727099003|261026121527099003|261102123227099003|10067099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|38350700014;
X-Microsoft-Antispam-Message-Info: vW6ffGKKHkgVZlMDQdgEvJoob2NvDxx27p9oMUDoPh72i3fp0vPMbeb2WLzClhMIYjZxNJazY/Ax8PVb0ixBpLpx9LdPzRvmYS2SqifarpSz5r9mT89U2ICNDZWaK7N8z2HDQHnEHFsdnM0mav58qjD1ocpc/pdyT8AkODa9IjcMeW6Hq9YQ2d9BhR+k0RJXI6mE+kzBVuGzD5//ovKcT00bpGz2rVGH2Xo5+E8/lPVUF9iyfJeLE8iKJBStGa5ldyNKivmYFTGTdrCkGOI7Mc+R4zxMntFg/RV44SpFQsIrKsOMe457u69t90j9sXdwFKdZaB2ymHXUN+QdL6fHu2fnHOb0NvJ4YpVhzPb5f+6q11jdD9ExwJ82nBW+wzuVNxEla1K/FyshQHWfigKA4wI6aVQhIr4BcQEEA4m36Gh0YEn661vPiKeY8o37rBrV6qjQLZQu86wJLiXKBgI6DA4nRA81qhcwPiI/yzW0M5rpGSbws4fq3qQgUALx4p/9d2ApgYcqxQGRbn4RrrZeIawqRKi+X99IMwedBHRjV8t+FOyUhr2G4GbnrXDIkpzYrVvuN+o2NqvI0jKZeBUUocWbVJ+XFHKDCyZlCAdciZlNayZwi1ri/oKvAcdr+kD4U2QAePKrMlMM+bCzX0md9Snuv2rH1MZabZJCUjJ1N2q1ADeeXUsmewBEwABeaEXp
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(376014)(7416014)(366016)(1800799024)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(56012099006)(261022075727099003)(261026121527099003)(261102123227099003)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(38350700014);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lgzNA7tH+upTtqs0SBvG4tv/kqudLerNkndsmuzhRN4f7nS45AwsV6U70OFs?=
 =?us-ascii?Q?80ejSH4DVszZl9MoeMTA9QmwRs8VrB1VLZqZt/p0Taf+pE4A70YLOyzqOabr?=
 =?us-ascii?Q?E1ciaA625651RlEJUZn+zSNMCF1wy5dYBanHyYduEeuBoSgOXikKh/EWYgAa?=
 =?us-ascii?Q?La1VyoHW7BCCXZp6keDgfX/6bsRdU9Il0ZO0moaXiT8Vz3eIYHVB6GulxVo1?=
 =?us-ascii?Q?tcEvKEjIlL4J+kt5QCbr380MOaXeBQz5mwDDmRVQNXvz6oWPUN8HqBVEOcGh?=
 =?us-ascii?Q?l/ZBDwekex/PTrXbvZT/dqvaMX+I6hvFfiBPrnGToDHJ5Vl9zvLAcFkqgApS?=
 =?us-ascii?Q?yfKZdShV6QmW0YOLEDre+WG4iJl9cQhJjsYawZ6WGryzZlWopVwjspbeYOlQ?=
 =?us-ascii?Q?ZkAlX95bUH+/NJCBxnhc8PlTIE1/Ux/LG7eod6BLUQ5lOEeFAmJLUDr/NvjA?=
 =?us-ascii?Q?nA2l3i47SDttCPXTt4YJe9HZDBFAx47xNh7W0XTe/CjjObvoLa8HN8IfEZ5G?=
 =?us-ascii?Q?/lComf1VWSDOGyCyVanTgcqDkMsTA7Un6mzujnl3kwFB98/rhQzYPeHEOgRs?=
 =?us-ascii?Q?prjYvggyjX6amDidPvpmYus0reQyr7vC5QF1rOQC5vwsPISy0jNvHmjrbp1o?=
 =?us-ascii?Q?h0odmfFZ6wlgGj/eJAMUAlwHhxcVLGIHkIsQb8V8ZIoOd1QzUDGUeDT9xRfN?=
 =?us-ascii?Q?sGP3GVqkAAdYdwaF2B35PKI1CE9+VjNpBAjlUA6gyZPkfBoNwyMglKQ6MpAL?=
 =?us-ascii?Q?FYIqPgqJ2UGjvfXFNrXwcb/6M+SPDAjSAXnm5ChC7FwYLkLrQTKX/NAbLoav?=
 =?us-ascii?Q?9nqrVR5nUdUzeIzNCPYWC+f24fOEpxLrnHcAu6R9mQZUpqqUGC4/2y/P/m2B?=
 =?us-ascii?Q?0RpZXdh6JY03sXe9i3czjvuoR+rYmRAhuY0fQGONp+HnnbvHECnMSyZprxSR?=
 =?us-ascii?Q?rnGHEyEoV779+cXj/BnywlhVRxSuo9EB17zQ55TC0BTsOO6ISSfmeVz1AQM6?=
 =?us-ascii?Q?hpIhXRDctdkUjn9D5kOGcKXp4izXjXiNo7dAMiVmVddvce2iEgstn9SH2lyR?=
 =?us-ascii?Q?iIuf6AUogFSar6RTLj/tMzzIYm2vL7PqY8vPwzC58/r4enBoe/hj9GfeXxog?=
 =?us-ascii?Q?ZfmgM2dyMjuo1EGkaJB9e1TSh+pcrhpHLvidsJdEDV4JJHYzY1aOI3BgQ7bc?=
 =?us-ascii?Q?WhrxMiHSMpXuV9r5HP9Eas/sMOZb8BKZdTryBW2gviVTpFn561k7GCSh1UD+?=
 =?us-ascii?Q?BWiGm7scDZlBtdEHPPOKJsUG9zeBZ6MZvyHuZ0qLyGnUgYs76D+aodzLrHkv?=
 =?us-ascii?Q?wvJq5S9VysAVNaGofR2+6NCAaTpWl98MwoHz6voAzE9WjyJ2jYTfThhKaXM1?=
 =?us-ascii?Q?ksWGrp/hsMaRdawm/3g2qim7N1ACW5xWDmU9pAJ5yN2BfGgooSUAeooC+mPF?=
 =?us-ascii?Q?EJHfSpkOS8aXACcAVJjaQtlYwiqt0xkkZXIMmGJWjb4VKs2dU/6mWCXgUCBE?=
 =?us-ascii?Q?+7LiVt7jmss6/ZDO2hHPsUZDGnHD5YCuK7HKumVIQZ0RF/44iI2sunvaQuai?=
 =?us-ascii?Q?bpXCHmKjKKrzNbsTCCXDFT655DkkSyxTItimFMPpMmvkxoBzkkEj+fhQ2WY/?=
 =?us-ascii?Q?0Hb22bvRgqFPfEDHCA5TMz74Xn9hHx8knfuANSGwjnlvLhRkRlnYSywdvFN3?=
 =?us-ascii?Q?6XDAdQaimNw/iuilke4G9urnsWFDDVkq4HWk5zmjFkER6dNVVZ3SvTpLd2kt?=
 =?us-ascii?Q?mSYkQNXi26Fx4DBedgMSiXXs1TOupiS31H1nsvr3EA+xynSCJZcF?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7dc54f6d-dec9-47b1-433d-08df51ed359f
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:58:56.0929 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bA30gON+Gp4slOacnk/WS8sATci7E9AlWN9q4pUSSlEw/xd5cfaT6FjA92dbUcoz+cRqkHcZ+nmmmpSS9ynKpaObJNxEsFppZjWid1qPRzCaH7X+GfAqAhkr2BlUUzNB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB17480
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

Hi Prabhakar,
Thanks for your series.

On Tue, Nov 03, 2026 at 05:20:53PM +0000, Prabhakar wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> 
> Hi all,
> 
> On RZ/V2H(P) and RZ/V2N the DSI HS clock is derived from the pixel clock
> produced by the CPG PLLDSI and its divider (HS clock = pixel clock *
> bpp / lanes), and the PLL in the DSI block has to reproduce it to within
> 0.5 Hz. A display mode is usable only if a single set of CPG parameters
> satisfies both the CPG and the DSI PLL constraints, but the two were
> checked one after the other instead of together:
> 
>  - Mode validation took the CPG parameters with the smallest frequency
>    error and only then checked the DSI PLL. A divider that lost on CPG
>    error alone was never tried against the DSI PLL, so modes were
>    rejected although another divider or PLL setting would have worked.
>  - The PLLDSI divider's .determine_rate() runs its own search when the
>    clock is set, so it can pick parameters other than the ones the DSI
>    driver validated.
> 
> The first two patches add the clock-side support, the last two make the
> DSI driver use it:
> 
>  1. Let the DSI driver cache the CPG divider parameters it validated,
>     per PLLDSI instance, and have .determine_rate() reuse them when the
>     requested rate matches.
>  2. Add rzv2h_cpg_get_pll_pars_validate(), which offers each candidate
>     to a callback and returns the first one it accepts.
>     rzv2h_get_pll_pars() becomes a wrapper passing a NULL validator, so
>     existing callers are unchanged.
>  3. Evaluate every divider against the DSI PLL limits, keep the one with
>     the smallest DSI PLL error and hand it to the CPG using the cache
>     from patch 1.
>  4. If no divider gives a usable pair, search again using patch 2 and
>     take the first CPG candidate that is at most 50 Hz off at the PLLDSI
>     output and gives a DSI HS clock error below 0.5 Hz. 50 Hz is at most
>     2 ppm of the 25 MHz minimum PLLDSI output, so the pixel clock error
>     stays negligible.
> 
> The cache in patch 1 is indexed by PLLDSI instance and shared by all CPG
> instances, as the DSI driver only knows which instance it targets. If
> there is a cleaner way to hand the parameters over to the CPG, I am
> happy to rework it.
> 
> Testing
> -------
> "modetest -c" on [RZ/V2H EVK] (DSI -> ADV7535 -> HDMI, 4 lanes,
> [monitor]) lists 27 modes instead of 21. No mode is lost, and these are
> the newly usable ones:
> 
>   mode        refresh   pixel clock
>   1920x1080   59.94 Hz  148352 kHz
>   1280x720    59.94 Hz   74176 kHz
>   720x480     60.00 Hz   27027 kHz
>   640x480     60.00 Hz   25200 kHz
>   640x480     59.94 Hz   25175 kHz
>   720x400     70.08 Hz   28320 kHz
> 
> Dependencies
> ------------
> Based on next-20261102 plus two patches from Tommaso that are not in
> that tree:
> 
>   [1] clk: renesas: rzv2h: Forward PLLDSI mux rate requests to the parent
>   [2] clk: renesas: rzv2h: Report the DSI duty cycle from the LVDS divider
> 
> [1] https://lore.kernel.org/all/20261029-tm-ssgrlpcsrc-2083-v5-clk-duty-fixes-v1-1-47f23de6bdb1@bp.renesas.com/
> [2] https://lore.kernel.org/all/20261029-tm-ssgrlpcsrc-2083-v5-clk-duty-fixes-v1-2-47f23de6bdb1@bp.renesas.com/
> 
> Geert, Biju: I would suggest taking everything via renesas-clk
> with an Ack from the DRM side, or providing an immutable branch with
> patches 1-2 for the DRM tree. Please let me know which you prefer.

I tested this series on my RZ/G3E display tree, where I have also DSI
support. Test was done using the following display pipeline:

	DU0 | DU1 -> DSI

All 29 modes of my display are working fine.
Here my results:

=== CRTC 45 (index 0, profile dsi)  .plldsi0 -> .plldsi0_csdiv -> .smux2_dsi0_clk -> dsi_0_vclk1, DU dot clock lcdc_0_clk_d ===

IDX MODE               REQUESTED[Hz]  plldsi0[Hz]  plldsi0_csdiv[Hz]  smux2_dsi0_clk[Hz]      dsi_0_vclk1[Hz] ERROR[Hz]  RESULT
  0 1920x1080-60.00        148500000    297000000          148500000           148500000            148500000         0    OK
  1 1920x1080-59.94        148352000    890111999          148352000           148352000            148352000         0    OK
  2 1920x1080-50.00        148500000    297000000          148500000           148500000            148500000         0    OK
  3 1680x1050-59.88        119000000    238000000          119000000           119000000            119000000         0    OK
  4 1600x900-60.00         108000000    216000000          108000000           108000000            108000000         0    OK
  5 1280x1024-75.02        135000000    270000000          135000000           135000000            135000000         0    OK
  6 1280x1024-60.02        108000000    216000000          108000000           108000000            108000000         0    OK
  7 1440x900-59.90          88750000    177500000           88750000            88750000             88750000         0    OK
  8 1280x800-59.91          71000000    142000000           71000000            71000000             71000000         0    OK
  9 1152x864-75.00         108000000    216000000          108000000           108000000            108000000         0    OK
10 1280x720-60.00          74250000    148500000           74250000            74250000             74250000          0    OK
11 1280x720-59.94          74176000    445056000           74176000            74176000             74176000          0    OK
12 1280x720-50.00          74250000    148500000           74250000            74250000             74250000          0    OK
13 1024x768-75.03          78750000    157500000           78750000            78750000             78750000          0    OK
14 1024x768-70.07          75000000    150000000           75000000            75000000             75000000          0    OK
15 1024x768-60.00          65000000    130000000           65000000            65000000             65000000          0    OK
16 832x624-74.55           57284000    114568001           57284001            57284001             57284001          1    OK
17 800x600-75.00           49500000     99000000           49500000            49500000             49500000          0    OK
18 800x600-72.19           50000000    100000000           50000000            50000000             50000000          0    OK
19 800x600-60.32           40000000     80000000           40000000            40000000             40000000          0    OK
20 800x600-56.25           36000000     72000000           36000000            36000000             36000000          0    OK
21 720x576-50.00           27000000     54000000           27000000            27000000             27000000          0    OK
22 720x480-60.00           27027000     54054001           27027001            27027001             27027001          1    OK
23 720x480-59.94           27000000     54000000           27000000            27000000             27000000          0    OK
24 640x480-75.00           31500000     63000000           31500000            31500000             31500000          0    OK
25 640x480-72.81           31500000     63000000           31500000            31500000             31500000          0    OK
26 640x480-66.67           30240000     60479999           30240000            30240000             30240000          0    OK
27 640x480-60.00           25200000    352799988           25199999            25199999             25199999          1    OK
28 640x480-59.94           25175000     50349998           25174999            25174999             25174999          1    OK
29 720x400-70.08           28320000    169919998           28320000            28320000             28320000          0    OK
lcdc_0_clk_d enable_count:

=== CRTC 60 (index 1, profile dsi)  .plldsi1 -> .plldsi1_csdiv -> .smux2_dsi1_clk -> dsi_0_vclk2, DU dot clock lcdc_1_clk_d ===

IDX MODE               REQUESTED[Hz]  plldsi1[Hz]  plldsi1_csdiv[Hz]  smux2_dsi1_clk[Hz]      dsi_0_vclk2[Hz] ERROR[Hz]  RESULT
  0 1920x1080-60.00        148500000    297000000          148500000           148500000            148500000         0  OK
  1 1920x1080-59.94        148352000    296704010          148352005           148352005            148352005         5  OK
  2 1920x1080-50.00        148500000    297000000          148500000           148500000            148500000         0  OK
  3 1680x1050-59.88        119000000    238000000          119000000           119000000            119000000         0  OK
  4 1600x900-60.00         108000000    216000000          108000000           108000000            108000000         0  OK
  5 1280x1024-75.02        135000000    270000000          135000000           135000000            135000000         0  OK
  6 1280x1024-60.02        108000000    216000000          108000000           108000000            108000000         0  OK
  7 1440x900-59.90          88750000    177500000           88750000            88750000             88750000         0  OK
  8 1280x800-59.91          71000000    142000000           71000000            71000000             71000000         0  OK
  9 1152x864-75.00         108000000    216000000          108000000           108000000            108000000         0  OK
10 1280x720-60.00          74250000    148500000           74250000            74250000             74250000          0  OK
11 1280x720-59.94          74176000    445056000           74176000            74176000             74176000          0  OK
12 1280x720-50.00          74250000    148500000           74250000            74250000             74250000          0  OK
13 1024x768-75.03          78750000    157500000           78750000            78750000             78750000          0  OK
14 1024x768-70.07          75000000    150000000           75000000            75000000             75000000          0  OK
15 1024x768-60.00          65000000    130000000           65000000            65000000             65000000          0  OK
16 832x624-74.55           57284000    114568001           57284001            57284001             57284001          1  OK
17 800x600-75.00           49500000     99000000           49500000            49500000             49500000          0  OK
18 800x600-72.19           50000000    100000000           50000000            50000000             50000000          0  OK
19 800x600-60.32           40000000     80000000           40000000            40000000             40000000          0  OK
20 800x600-56.25           36000000     72000000           36000000            36000000             36000000          0  OK
21 720x576-50.00           27000000     54000000           27000000            27000000             27000000          0  OK
22 720x480-60.00           27027000     54054001           27027001            27027001             27027001          1  OK
23 720x480-59.94           27000000     54000000           27000000            27000000             27000000          0  OK
24 640x480-75.00           31500000     63000000           31500000            31500000             31500000          0  OK
25 640x480-72.81           31500000     63000000           31500000            31500000             31500000          0  OK
26 640x480-66.67           30240000     60479999           30240000            30240000             30240000          0  OK
27 640x480-60.00           25200000    352799988           25199999            25199999             25199999          1  OK
28 640x480-59.94           25175000     50349998           25174999            25174999             25174999          1  OK
29 720x400-70.08           28320000    169919998           28320000            28320000             28320000          0  OK

For all the series: 

Tested-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

Kind regards,
Tommaso

> 
> Cheers,
> Prabhakar
> 
> Lad Prabhakar (4):
>   clk: renesas: rzv2h-cpg: Allow MIPI DSI to reuse PLL divider
>     parameters
>   clk: renesas: rzv2h-cpg: Add validation hook to PLL parameter search
>   drm: renesas: rz-du: mipi_dsi: Improve DSI PLL parameter selection and
>     cache results
>   drm: renesas: rz-du: mipi_dsi: Add fallback CPG PLLDSI parameter
>     search
> 
>  drivers/clk/renesas/rzv2h-cpg-lib.c           | 109 ++++++++++-
>  drivers/clk/renesas/rzv2h-cpg.c               |  15 +-
>  .../gpu/drm/renesas/rz-du/rzg2l_mipi_dsi.c    | 174 +++++++++++++++---
>  include/linux/clk/renesas.h                   |  38 ++++
>  4 files changed, 300 insertions(+), 36 deletions(-)
> 
> -- 
> 2.56.0
> 
