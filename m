Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18338606A32E
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=g+00PZYf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79D9A10ED7A;
	Mon, 30 Nov 2026 08:34:24 +0000 (UTC)
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazon11013004.outbound.protection.outlook.com
 [52.101.83.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73FA210ED7A
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:34:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YwSlu7r/peA7+Wzekv+wJA6H7zvIWLRPZlG4lBY44On+c/rS36UH9uy7QnHU9lg7EMB1gPXJmVVZz4m5oDppdVCDI6+LQLfHms8CN3sQw3V3q+txYm09ttwrOEP93JkKHuBd51hzk6CWvANexwBmJXLd6w25IgeoD8wlXaJMLFskShTXC1LsGcpu7Psd8TjjJQj34RbV0KqGOgdYxcHwPjBy46tKEv8dGSavWugjoiihZl3HslNIMP/xBSfTETO4bNPwlro+ggWJSOUTAoUgHMMau+vGfHhFyKpHOWCYDUmS/7SFbr0wozc1Bccuo064UeOEG4M3emMKEsVi6aKewg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G1KF9/9NYmnqB3FDf1T4aAx0BiaOy21PeD9aOdioCBU=;
 b=QSEXzUK1E48rYt6Dxop1V1XB9cKqE1GYh7GoPw1dgJJ+HSRaa/4dIqiG651/f0rp22VpNgtIeMn13u9kTY22OLfa0AhT5SIoQsCkpPGjzPVH1QJeuoPmF5CDhXXCPLUp+IGrErlr/4+NwKSwihSL0hCDwuWo8cQg6W+/xUPzQKinb+98uAGR6NyiJ39wZ+RAFF6AeqwYDvkXD6F5BeJLYWHFgcVbOhhczMJm0xcgOAIqQa8q/Bg96itmvV5knTnYsXbnWrgD8dCACHPcdptOLkzVX/aF9YpLyjPtIyHt0eLDsmdLisPLsqjz61An6fDE08rhDxysgzZvsCNVjvx82g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G1KF9/9NYmnqB3FDf1T4aAx0BiaOy21PeD9aOdioCBU=;
 b=g+00PZYfThqMcv7I0KrCuRU9DDp3xDMkuX2qlpmlKFDokAG2YjCLZJQR7xApT2kg1UMWSq31RXcwxaWUtEO+gaDYb859kJISxJbmKMIzgOxzMc6wD3ZohtqIVMSph6ezHvUyO5iQq42IKP20xop0HEWolr71rK6hhs1ob/3WCUyMkHqpi/oB6EOOexbzmiUstUyyywEO8oZX8abDzYJ/mdA/LQwyxiiuHCQAkmP3+Iw9wULDz0a9ADLS3GjXCttvMStdCU5+IYKcN0FZdRFQV4uwM4/VUC3iXHIQkrLIiJ65CspOWi0fqPd3KC2stgdUwMtY8S5jT9o2zSMwMXJqSw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from MI9PR04MB350878.eurprd04.prod.outlook.com (2603:10a6:290:c0::7)
 by GV2PR04MB11327.eurprd04.prod.outlook.com with HTTP via P2P;
 Mon, 30 Nov 2026 08:34:14 +0000
Received: from MI9PR04MB350878.eurprd04.prod.outlook.com
 ([fe80::8537:1cdd:6c49:6151]) by MI9PR04MB350878.eurprd04.prod.outlook.com
 ([fe80::8537:1cdd:6c49:6151%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:34:14 +0000
Date: Mon, 30 Nov 2026 16:35:55 +0800
From: Liu Ying <victor.liu@nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org
Subject: Re: [PATCH v9 08/16] drm/imx: dc: Add PRG support
Message-ID: <aw01azx6KcQlOZHm@raspi>
References: <20261103-imx8-dc-prefetch-v9-0-3b985e7636e2@nxp.com>
 <20261103-imx8-dc-prefetch-v9-8-3b985e7636e2@nxp.com>
 <sashiko-outbox-194645@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-194645@kernel.org>
X-ClientProxiedBy: SI3PR03CA0005.apcprd03.prod.outlook.com
 (2603:1096:4:297::10) To MI9PR04MB350878.eurprd04.prod.outlook.com
 (2603:10a6:290:c0::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI9PR04MB350878:EE_|GV2PR04MB11327:EE_
X-MS-PublicTrafficType: Email
client-request-id: b5d1738e-98f9-48b2-9ba1-4c1eb95b29e2
request-id: 5ba1d90b-3525-48d2-0e20-08df4ebcb6d5
X-MS-Office365-Filtering-Correlation-Id: 5ba1d90b-3525-48d2-0e20-08df4ebcb6d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|19092799006|10067099003|56012099006|11063799006|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info: ih5Y9VoEYKWOYBNj5jAc1oLY7bBQZvg3ka3bKc656fToyVkS1q2843WJHWO25JeceQ9ily+Pf3xQZ1EoZGKmNqynexSwqMLH3np8IfcFZ+XOc/qY86fBIzrwStE6STExLNCHJ8cypXtjKdRTH1eZb/dGvmTLSylQQnAhUdK83QAwSi42w/chmALEMojjZmLPAu0pNWpRenWBvfs3fnIQjt+4BPUuY3iteMYRv2cRl7q6rp+Oi+S4eJf5z1oXmeA+k/hkaagS2Qjc0BiUuZ2bukTFT1TI92CJbh0H5czyD+YhFt4/89TM3KdX/K/J8DEdF/GJbummZy790QnZhXxiwiatdGuH/dfAQmlml4ShqcQAeS+NGEEc9paYPWzhzqbN5eDEHAkWuje0qIfOD8ZEekEh5gwydwDTgvJ/oDkGYyJErFXM5KToCzjy3mWyVSpmrMTSMBKaSFTdxukNewlfVppFfqYv72XBtDUekKj0om2MppiIwtXQtVpztOgZDfOoFhAeV69siHWvEtvjiyuWsQxUagTDMgA0DYGY3EIv+m5RWcbJcdObeM2tW7HIs9d/5FD8u6qZIeaBJd4gQyAq+ePGWp8NfhQuNzdqpIqjATY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(19092799006)(10067099003)(56012099006)(11063799006)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(18002099003)(22082099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?ObSWbAQY/a8kKIC6b2cfY7tRIVaojuV4w/ih4wL2mHnTceU21odSsmG1Qg?=
 =?iso-8859-1?Q?9yMUlqoQ7z8lNdEclVytvQJUXuqAnkwfMzMV7e6gXRi3jY/Kt2hePbTutO?=
 =?iso-8859-1?Q?SE8b7MPNNk0BEQ0EC3HcpUUGfEGBitAvkRuXQrNt5P++YZIJb4mb6aSIjz?=
 =?iso-8859-1?Q?qQh0c0QFp6KL21w00m4J1ALLXNy1iDHrdN7GwN4dfCAFYy9gnZ9n2AlUkm?=
 =?iso-8859-1?Q?fXg+S9hIzN1feEhw9rPXklNYtEUwnLlqf2wttPdDqMq4MDs3/ZPm1FkbDn?=
 =?iso-8859-1?Q?/9WJjNgNvKa8hQfN3WLJTEMWPpIiC75wM8mOWVBZZj/0591bwZbOn1Fteo?=
 =?iso-8859-1?Q?n9TrOo1jJtfFfBT9N9vz3fE3IuKFrUpUoafOqqOejlFrlwlWgsDrl+Byv0?=
 =?iso-8859-1?Q?1/pSP/kPdyRKjzFbSQhw92qRbgDCg6pjD8D5KkWviAIt1yn5/IozAmehzC?=
 =?iso-8859-1?Q?/XsU0KYVT7KbTcvh792jiv5WU2XZZKvMTonM49KVEpPMEEPB0qEe1dGjr3?=
 =?iso-8859-1?Q?D809yb1oZz/RVUGLNz0c1wRrFLLqmLgbbf5KF3KH0qbgKo2yM3fsh3zKgr?=
 =?iso-8859-1?Q?bmdGXQ/QKPnBAzPvgyUZIJ7sUjE0C3t3qgARXRpmbKI6HeBVWKJVVaXYhf?=
 =?iso-8859-1?Q?SlNG+9yi/m4RQ9XBQmeUs9d3LtFIMO+MxAi4yTSwQro0JP4A0V8X7jzyfO?=
 =?iso-8859-1?Q?aet9tGvY/HYRKkxSvlkLiBSZWjp4WAoTcKEFraq2BDhdFOPM0RFW/EyglB?=
 =?iso-8859-1?Q?TMrzk16sw95tUpiFEwYxRnfP6vcjYU0IkEL4ZOV3F1Mdom4ibpwvzixppd?=
 =?iso-8859-1?Q?9booRBfAgeJuPWFNazTKLYIFbzcZZealUXOCgB8hdXkcKd/Sc1vFeWft8m?=
 =?iso-8859-1?Q?BhjD4Gy/CVHEkmZie7BCev6Sx2ZGGonYSp7aUsL1GDNHji/zdvybVgy3kw?=
 =?iso-8859-1?Q?3ppTPE4Y6aAiSjafkFSRh2E1fYsC1ddQBugiVmRKg7Lqz72KXPK/bidCg3?=
 =?iso-8859-1?Q?eLCys/37SEA5FXE8jvN4iCLbz2aDhyQ63ivY4W675loTcBDjbEbb6a+Ofi?=
 =?iso-8859-1?Q?tfFkW8FDjBVXbNghjLy86p0LhsJ8ucI7DFhpWcezq2tAsLJ7Ats6fOkD+h?=
 =?iso-8859-1?Q?x2/abHhCyXI4TEL1opjnFy7OBKXY9OV5X/vY1/fJGgpkAf7cn7PEtusx9K?=
 =?iso-8859-1?Q?GuhJIfe7k6lt6+Kzp+tOgv6we0Q4ZolUFiAZSY1+x4vx4FM+2mhtEKpqJ6?=
 =?iso-8859-1?Q?ABxON2yX0HRKYwu1tAQD/ILcLxfLZ8CsjDKtqrmEXfn7NYJooAN6cFbQkW?=
 =?iso-8859-1?Q?v5Isp303X3ephw40/vzSl1//5vaNw5s/KawodgsnQa2efqYYBS6DawnmYH?=
 =?iso-8859-1?Q?oArS7HvkhA09IV1zR3ERtDuepArMzCsC82Hv4BshJkJVUVGfqjL6cHIBOI?=
 =?iso-8859-1?Q?ZTgNe1/oXaN+vOp2oYyYUtJg23yVFvqgSH3s9X8wzXVqsIWXs9flxhkyLs?=
 =?iso-8859-1?Q?iltgBk9Voi0gXdVuwM0Wv8AP1sid2r17w/W0FJ2no0qtAy8G1URN/jM9VY?=
 =?iso-8859-1?Q?MxHpaOh11TRPHvT/80xsdvNTA8AX2Wm1+gZy2YqLuxZT4R4svVjqh4euGd?=
 =?iso-8859-1?Q?Lb3vhQitd5j7CcIR9WdcuB9jC8Z7zh264v5QmGupfWVn1vLT/f3yAmax/7?=
 =?iso-8859-1?Q?HYNMIwtCq+NGJ+WVH6xhd4Xd2GlPFgGURLCim9zfp4NhiAwBtbUdO7CmiY?=
 =?iso-8859-1?Q?ub/MQClQKkeV2S2vdndwfluP/jd/wmezXQvbAFvC7/BDUBHfWtS67yrE/B?=
 =?iso-8859-1?Q?z88UgJUyfQ=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ba1d90b-3525-48d2-0e20-08df4ebcb6d5
X-MS-Exchange-CrossTenant-AuthSource: MI9PR04MB350878.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:34:14.0822 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: he4VfOlpg4SlY2QwGM6LbLg24gG30Ppv17DBpth7vftgf0dDr51d0Ko34DsbTOdEizzcT2J6by3NMAFTiqWrbg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11327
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

On Tue, Nov 03, 2026 at 06:36:22AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential issue(s) to consider:
> - [High] drm/imx: dc-prg: unclocked MMIO and RPM underflow in dc_prg_configure()
> --
> 
> commit d1c395ad8b2bd23da43b9ddd3c832ab32084d33e
> Author: Liu Ying <victor.liu@nxp.com>
> 
> drm/imx: dc: Add PRG support
> 
> This commit adds a platform driver for the Display Prefetch Resolve Gasket
> (PRG), which sits between a Display Prefetch Resolve Channel (DPRC) and a
> FetchUnit as part of the prefetch engine.
> 
> > diff --git a/drivers/gpu/drm/imx/dc/dc-prg.c b/drivers/gpu/drm/imx/dc/dc-prg.c
> > new file mode 100644
> > index 0000000000000..b80ce5e641173
> > --- /dev/null
> > +++ b/drivers/gpu/drm/imx/dc/dc-prg.c
> > @@ -0,0 +1,317 @@
> 
> [ ... ]
> 
> > +void dc_prg_enable(struct dc_prg *prg)
> > +{
> > +	regmap_write(prg->reg, PRG_CTRL + CLR, BYPASS);
> > +}
> > +
> > +void dc_prg_disable(struct dc_prg *prg)
> > +{
> > +	regmap_write(prg->reg, PRG_CTRL, BYPASS);
> > +
> > +	pm_runtime_put(prg->dev);
> > +}
> 
> [ ... ]
> 
> > +void dc_prg_configure(struct dc_prg *prg,
> > +		      unsigned int width, unsigned int height,
> > +		      unsigned int stride, unsigned int bits_per_pixel,
> > +		      dma_addr_t baddr, bool start)
> > +{
> > +	struct device *dev = prg->dev;
> > +	unsigned int burst_size;
> > +	u32 val;
> > +	int ret;
> > +
> > +	if (start) {
> > +		ret = pm_runtime_resume_and_get(dev);
> > +		if (ret < 0) {
> > +			dev_err(dev, "failed to get RPM: %d\n", ret);
> > +			return;
> > +		}
> > +	}
> 
> [Severity: High]
> As reported by Sashiko on v8 [1], in drivers/gpu/drm/imx/dc/dc-prg.c, what
> happens if pm_runtime_resume_and_get() fails in dc_prg_configure() when start
> is true?
> 
> Because dc_prg_configure() returns void, the error is not propagated to the
> caller and the PRG device remains runtime-suspended with its clocks disabled
> in dc_prg_runtime_resume().
> 
> Callers that proceed after dc_prg_configure() will then call dc_prg_enable(),
> dc_prg_reg_update(), or dc_prg_shadow_enable(), performing MMIO writes to
> PRG_CTRL and PRG_REG_UPDATE while the PRG clocks are off. Subsequent updates
> with start set to false will also write to the PRG registers without clocks
> enabled.
> 
> Furthermore, when the plane or CRTC is later disabled, dc_prg_disable() will
> write to PRG_CTRL while unclocked and call pm_runtime_put(prg->dev),
> underflowing the runtime PM usage counter on prg->dev.
> 
> Should dc_prg_configure() return an error code, or track the runtime PM active
> state so subsequent register accesses and pm_runtime_put() are skipped when
> resume fails?

I've explained in v7 comment[1] that if pm_runtime_resume_and_get() fails, then
it should be fixed in the first place.

[1] https://lore.kernel.org/dri-devel/auRC-xz5IYaHf_AP@raspi/

> 
> [1] https://lore.kernel.org/r/20261030-imx8-dc-prefetch-v8-7-c4f81afd4533@nxp.com
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261103-imx8-dc-prefetch-v9-0-3b985e7636e2@nxp.com?part=8

-- 
Regards,
Liu Ying
