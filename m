Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF52E606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=VJa2LVod
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50141113757;
	Fri, 18 Dec 2026 14:25:58 +0000 (UTC)
Received: from TYVP286CU001.outbound.protection.outlook.com
 (mail-japaneastazon11011021.outbound.protection.outlook.com [52.101.125.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70BAA10F1EB
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:25:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CJ2UP6MzxFVJwx70xB6wLPXJxokeSOnj4tw2EecSeNHTsaJ0tlhV84OKITaAmbSJ98p+O01oK+lOkaGXVwr5PVEOb57Vd670NSbDW22TdAXmp6KNMdbstBa7kRZhyaQubkB4UhX5J3A4kxwOe3QjXq4UOm7tjfNFZzKTbxVgMXCQfXwm6WQQz3HFrNMpyFB0EIovy8qXqsgXwc7ztvqlUl9kWSONfYUGUjTXD1vvqS6b1EC3UIu0vAMDF7STd9GNsWnapE2i8r7XRXniDFl21meqSerYpgR1GsQDCWj1C1dfnTxNZ6GazhF3kO1GczB0PW3elvq6f9SPSHiHCp3a7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LN2gMg1TVoksEnBO2mzAy05LBmsZdoUnpnebCdQE8Nw=;
 b=Vs/q06oXNrBbQ4qejmDwIEWBKLCfmgpPHsCSXZXWr1rqZ8XiXhTxqlHdYmuiZTEtlEOGACxGrElWvDnbbc1g9qGv6weHajTv+2W3dZfqu+RwAZwjjxQekA3yR6elitbdJEUdmEJ+qzX13UtA8i4BtA0y+ADa9XJp5HZMe5LAesm7HyaO+fMV9gFmECpLod3Q8FHGwvkuyWirypymaHQckmHO8PDLGmidlCoiEdfQiyqpdP5m9TP6fgKFONbc8+PpdVDjRvGZSk4j9VfWbKC8WYMA3Vr4bkz/G+QvKDdM1XkzotZMtIBkzDPyf2TIfc4dTG1mU5c7wEQjHkXqwWV4Aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LN2gMg1TVoksEnBO2mzAy05LBmsZdoUnpnebCdQE8Nw=;
 b=VJa2LVodeNEaDtkppcWg5laiy7VkKczHf/hj5XE6oAGClD/CBzPrf2aWNU4+DcX0o8w8HBhWg0aRZyOfylG5HqXN5jKnZPNKLzTJeyBKVvqgnZtshFwX9d+WYzQRTtoOOQuuX4uNZcYjHg/h2d+/HhxHt/qaFonLz53Ng6Y9cSU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by OSCPR01MB16047.jpnprd01.prod.outlook.com
 (2603:1096:604:3e4::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 14:25:47 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 14:25:47 +0000
Date: Fri, 18 Dec 2026 15:25:31 +0100
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
Subject: Re: [PATCH v11 01/13] drm: renesas: rz-du: Count all registered
 encoders for the possible clones
Message-ID: <ayVCW69Qtx101P28@tom-desktop>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <ca0bdf17f0a92b10e1a1bf5dabeacfd630c7f56e.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <sashiko-outbox-277482@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-277482@kernel.org>
X-ClientProxiedBy: LO4P123CA0152.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:188::13) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|OSCPR01MB16047:EE_
X-MS-Office365-Filtering-Correlation-Id: 850a7e8c-dce7-4203-ae24-08df5d12cef1
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|52116014|376014|56012099006|4143699003|11063799006|6133799003|3023799007|22082099003|18002099003|260925021311599003|260925021911599003|261021121427099003|260925022911599003|261102123227099003|261028144727099003|261009223027099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: zmfTBvs6LXYb352xStAbvKzM2gS+EWlSGk/J/ghywQQwxIAsW4Zk3Jt9pKpktBZTEiIM8qXGc1oNERyABhASbfddOWmcpnK+DN4BD+8v+rZPgOsGn2T9Y2oGCZ/cr0jFr4ponXq8v6UdCoUyUl4evwZUskDotTmbSVUnTjYQc3bl13pknP5w4+kVbLcj6b5Cva5zgZGNKu4AHW8lQDzphleVQR5YDBS/rh8C9akY/3KFdv4WZ99yuQGFabWZsqszfyGh0yFD1JvogP3nLnmsw15O0j6Fnd7ipIPmmCcbSZhh7/RvUdab8jW1CKHfUJwtomgDSjpcDJKWen8oLu0IOVkL/lPHGHimT4GTt+S5Iyu9C9AFOeXEK4bJDFqu2j0Nf8RVznPPVYiN4+aAeHxoEf12tymFDVXGgfW3KCv1Nbk0IbqLkuQNQXkXtlC7UVlURLtGxCdXf5O0WcsgLc1Z2bH8D0BOaDzvCq3on/cYecikt7rmNtmq9vCKOBjSq0ssQybB9uuJhxaLtHNzu8ueB5/W3Fq2VXD/kjzo6J4WclQdqR4cGQjJe0nkiWK2QHfg6jH6616InRep7Mrx1nU5bgZmxvGHTCqLnNm2Hj0JZEFuKjoHao0w1vIG8ZeYNRy8lmrzqG8GWUMShtG8aLX7lZ+UmiRdmWVbSD4P3L/UebA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(52116014)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(3023799007)(22082099003)(18002099003)(260925021311599003)(260925021911599003)(261021121427099003)(260925022911599003)(261102123227099003)(261028144727099003)(261009223027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?UjVI8qRFSDchfLVoTAxhu0RYUFIZgBmqmVnDrnHeMDhwlSlDIPVMk0NvQX?=
 =?iso-8859-1?Q?mghC65dlkgsezIBRqym3Xi+D5KCT5/IraZ+rhg519qhQf2dBBlv0p0oBxt?=
 =?iso-8859-1?Q?OPlbFGYRIN3jiQQ/7gfZZWtFbcJ+t4uHuAcS3GHHiEEtpETEt320oQUJct?=
 =?iso-8859-1?Q?MusB6q9tsV6/gI1t9bbq0oirTta95DlYrO/k22PSiXTUvmEIzMblCOc+HN?=
 =?iso-8859-1?Q?JgA4pJj20AWJ1eO8YvEmJemwaeAb27TUDgTPjSSf+7jwmasiFHhQDYcPUe?=
 =?iso-8859-1?Q?pjr7gFCqbj4+k3O+PZ4EnSCYS4yMwXBbT4eWGUP+Fh2Rpy65S6cInK1pQC?=
 =?iso-8859-1?Q?MCHtMcI5OjEMecgDMyvM/YNtpmcuOkH/26Zzhh8vcdRJoiK/8n8z4Zxdex?=
 =?iso-8859-1?Q?ng98z3GiCfRBnuFZDEmr9v4vdYaeM7pdvDsx+xW9TMkjmM3marbdIHD3hT?=
 =?iso-8859-1?Q?OjVOflUNRvsMxiSZaN/vNPzHff83gkWMfoeyOsP/UIeQrriLeFTSsupROK?=
 =?iso-8859-1?Q?ow/wIxTziGGpSZwueOFngoj3NOK07J5x8eS71YxcRn055GTWvUkcL9Yea5?=
 =?iso-8859-1?Q?nvJanDsLGDZuWC/bkaUWMjWxwzwyouy6pUZkknel+W6xGd2LQIZW7C594S?=
 =?iso-8859-1?Q?QnzsXT/Q934fV0DgNIaZCQAKk77RYVAdRxGjSMW77axNpq0+7YngFkncoH?=
 =?iso-8859-1?Q?9lCkGlg1KPonD2ci7yWPbmnUVcxRl7+EwUNwWkZ3vPwgk6VrF5ynIg6pd6?=
 =?iso-8859-1?Q?VUi6nhVm643B8m2k8x9cDMHZWu80yeVhVebpdFjyINS+eWcmr7sFlVu+g2?=
 =?iso-8859-1?Q?DDwkG76/5cFhTxg0+rmdhc30tNB0/KELx5KZ4kRdGgZ4u/HOOiUCCT5GRZ?=
 =?iso-8859-1?Q?mpkPVpV4Y+Gx2JvZHVsY1maxhc3mfow8AFMdgP41/E2ewbXMcbAJG60le8?=
 =?iso-8859-1?Q?m1klxd2jgFWbFcN4OeJywbDjFuD3Xc53ERCQdQ+T2iLj+9EFI7zcGurXUD?=
 =?iso-8859-1?Q?a69t53YmQWOioQLBt6K6pcjKvhQ6eFVXKHG89vbdc66rXRDZG60wRc4ZYy?=
 =?iso-8859-1?Q?sTsEERjcBIvEtswPEVBNZjuOelpRPFZ0ElAHcVUVTRNQi5omWN/9ZVDoeP?=
 =?iso-8859-1?Q?UAetRG2ORzWSmvjxHRLbSI0ZFfEc0HbtcHmj8WgfeBXfdJGh0hz8b9c62x?=
 =?iso-8859-1?Q?5dBe13xgcB7jbWaU2xSuNLATfl2ziapY80Q1txYS/HN/Cqu0NXq0+XfdqB?=
 =?iso-8859-1?Q?6e8+3lZUael7yI+NXGSbXAv7rOvqvEtG3RYCJq4ky4jh9Bkg+T0UR+vVCX?=
 =?iso-8859-1?Q?RPraFbMJJE2/pS0Whr6Zz5qJuSxGXimVfchQUHsF6qa1e9hGP+ws/adlpn?=
 =?iso-8859-1?Q?bdxo4PbBOh6wdrTpCdk4WRfyrL0dcm/eRsrLZ1jS6iInaHYYjJ8mmdd4Zt?=
 =?iso-8859-1?Q?mqpmINVSHKlzXgNz3YW/d7+Qxmir1qj6zmsn25WeLYApj5ddmCgpbTMHfQ?=
 =?iso-8859-1?Q?Ix8teJiZ9ymQIjhWMZIoDSPyRNr0B9exBGbXNy5KXnxmwJ7i5+wMfQGAO1?=
 =?iso-8859-1?Q?ehw0rw4y4im4DO0Zz0J6xtlBh3B6dAeXh6WSCW1jpzwi6+yfDgbtUpIcrM?=
 =?iso-8859-1?Q?F0tkVQJBO8OL94AavpVcy4Ci8I6Yk9DDwBo5H/GOIj2eToaimqujoTyjal?=
 =?iso-8859-1?Q?yTjcKMSbJTnC6IG33Vw9rQ25K/p0Ei06vooi78CpnOd3w9L/W2zC2xrj3J?=
 =?iso-8859-1?Q?v2jI8j333WdqBltYujzhfncAnatc3EG896/UKbPVGOpZVTEdeIfN+2xbT5?=
 =?iso-8859-1?Q?M1KEaDsiDF4y6zeSxoFYeocgfg1zw6zebWNMoE7IWC8ppBYmV4PO?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 850a7e8c-dce7-4203-ae24-08df5d12cef1
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:25:47.5681 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GDDDGk+6ajlT55Pud4y4ikfM094QqNx8GMjyCnRtNCfLXb++lol4x+/EgGUemOhe1hGUoYbnmOq3am33a2LhF8fSRA4QJ1b3LkiSqP143/Ei5Pv+FrfAgCUcw5Z5CiR4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB16047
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 11:42:38AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/renesas: rz-du: possible_clones masks missing
>   failed-encoder cleanup
> --
> 
> commit d0777090ef1b5cf5e16e9660011fdac7436a7b52
> Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> 
> drm: renesas: rz-du: Count all registered encoders for the possible clones
> 
> This patch changes rzg2l_du_modeset_init() to compute the encoder
> possible_clones bitmask from dev->mode_config.num_encoder instead of the
> return value of rzg2l_du_encoders_init().
> 
> > diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> > index 07171f2f3052f..7d2a8b2cd739e 100644
> > --- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> > +++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> > @@ -455,7 +455,7 @@ int rzg2l_du_modeset_init(struct rzg2l_du_device *rcdu)
> >  		return -EINVAL;
> >  	}
> >  
> > -	num_encoders = ret;
> > +	num_encoders = dev->mode_config.num_encoder;
> >  
> >  	/*
> >  	 * Set the possible CRTCs and possible clones. There's always at least
> 
> [Severity: Medium]
> Does using dev->mode_config.num_encoder here mask missing cleanup of failed
> encoders in rzg2l_du_encoder_init()?
> 
> When drm_bridge_attach() or drm_bridge_connector_init() fails on one output,
> drmm_encoder_alloc() leaves the encoder on encoder_list.  Widening
> possible_clones silences drm_mode_config_validate(), but still exposes the
> connector-less encoder to userspace and advertises it as cloneable.
> 
> If drm_bridge_connector_init() fails, the attached bridge chain also stays
> pinned to that orphaned encoder until DRM device release.  Using
> drm_encoder_init() and calling drm_encoder_cleanup() on the error path in
> rzg2l_du_encoder_init() would remove the encoder and detach its bridges.

Before this patch we have:
For all encoder rzg2l_du_encoder_init() was called, this internlly does:


	1) drmm_encoder_alloc()        -> this register the encoder and
					  give an index
	2) drm_bridge_attach()         -> can fail
	3) drm_bridge_connector_init() -> can fail

if 2) or 3) fail the encoder registered from drmm_encoder_alloc() is not
counted into ret. Then the number of encoders really registered is
wrong.

For this reason IMHO this count is wrong.

	num_encoders = ret;

The real number of the registered encoders is given by dev->mode_config.num_encoder
even if 2) and 3) fails.

Then later the wrong num_encoders is used for compute possible_clones:

	encoder->possible_clones = (1 << num_encoders) - 1;

And the following message arise: WARN "Bogus possible_clones"
because num_encoders is different from the real number of encoders
really registered (drmm_encoder_alloc() step 1)).

The orphaned encoder is not introduced by this patch, it has been there
since the driver was introduced.

To resume:
 - before this patch the driver is using a number of num_encoders
   that is not real, the number of really registered encoders is given
   by dev->mode_config.num_encoder even if 2) and 3) fails.

Kind regards,
Tommaso

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com?part=1
