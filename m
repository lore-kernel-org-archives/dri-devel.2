Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FCF606A680
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=YWvYRqOq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E4001139AA;
	Fri, 18 Dec 2026 18:31:13 +0000 (UTC)
Received: from TY3P286CU002.outbound.protection.outlook.com
 (mail-japaneastazon11010043.outbound.protection.outlook.com [52.101.229.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4132D1139AE
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:31:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cko+2iNmAanqdGF1XZiOLTxHu9qeRaKLUwMLxqZIR+JfwWTwpwgzozb0mM/lglRzySs+LpilEkGXAOl2Ridp6zzr4zLPQbRqpETARsc1Xy/5BBYPaJ0cSqtj3orEVJENYLuEyZ7s8ZDEiORhobntogepPpJXsGz1pTKcB/AhSWDCAS1NvfHWmLUVNyBr17WxayesCAcv1JcDOk1+SaBpDvSvm7p0lU5X6GTzjWcNVP+qCYvf4ZvTHsZY61TK9mCooPYAHsAX2HPGDQfW5AF/r8+d5oOseqsfbxqrThWQhCXoAM6WZ41ffot+Bg3eNehtKZDtkvRfMfxPwdK6fOuCcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KpMsqzmOPkPPeoXDDpkHDhnCBkx2ew4jro8UXMO8I5A=;
 b=RiSHq80c+Vp15I1neiTh6T8Nbf/+dF372KnzM0t6Hv7vlIWQDGLps5TsydRvwTZvy3OgjVQgIk4avrQvszZf3vWQ7xntXDy98NFBvXK07RtmBsaJXHWSxRpUlaKC8GXDtH9U/EYlK6yX05uE7gdT2NH5JTgWzGCLp6bMHS31c0ACvniXcCrBIx2zWKtTKY8glyX/lo3BQhuteWPG33jKt5lsX8J0E+NtrQNWUDnuxIYiAfxHALGRrTkkxjf41wJbbbfjQ5uqhBPkkPP3bNckv3ksrtU2GTGhELDjg+9Hh936zp6QJinuYtnNuRRujxRqwqsHRznz/yAh2SCwi0EGeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KpMsqzmOPkPPeoXDDpkHDhnCBkx2ew4jro8UXMO8I5A=;
 b=YWvYRqOquPBAVnfE/aXjwoa8+8skOQ9TROdOCBufU1f8kKxWI9r4RbVtz5UfOf4RWzmS3yVZFFtXRNH/DYzZ2OKtoNqac0SW/M7JIPeCCApv4MWmWwnQS8r6EhEkWrKxyZv3EOm4l3jUhmmLLwoglGbsy6xOVF9K9gZAY+NltJE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB16302.jpnprd01.prod.outlook.com
 (2603:1096:405:2f2::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 18:30:58 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 18:30:58 +0000
Date: Fri, 18 Dec 2026 19:30:48 +0100
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
Subject: Re: [PATCH v11 11/13] drm: renesas: rz-du: Support several DU
 instances in one DRM device
Message-ID: <ayV72A5RisPGVxFF@tom-desktop>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <47136b78a9a94a0b68af12553ae8cdec9732a177.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <sashiko-outbox-277512@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-277512@kernel.org>
X-ClientProxiedBy: LO4P302CA0003.GBRP302.PROD.OUTLOOK.COM
 (2603:10a6:600:2c2::10) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYRPR01MB16302:EE_
X-MS-Office365-Filtering-Correlation-Id: eb16b105-1a4e-41e6-33c6-08df5d350f93
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|52116014|376014|18002099003|22082099003|38350700014|10067099003|260925022911599003|260925021311599003|260925021911599003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|6133799003|56012099006|11063799006|5023799004|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: pmRm44+h9AgeA9Ni+lSAP6acfvxJ8N3RFKbyQx3e55tPrLg3DVh7qvWPDt3xX6+92LR+Cfv2oegFHrBbPd1N4EfdMhdnZuOo4iJTCWpqKeTunoXbAl+z/tdmfNTyLmz1/c1tjD69O9k8/ihBMw5seD0NEdNGVnOzWUMRFZgbtYK8Ji1pHg9plaHdXdDDtlVOazEWgyAtD7rw8LudmshxvChx70GtimwruFXSm43qaERE2gzZiVoQpJgo7HFvFllciIKHd1EqBpgfRbbzRWZ1t6pAxNjr07zc6QCSd5ANFJxRwS2oxgLUObocEMCRn2LOzl/VDtB9FVw1xbmB3mg/w9tMkcgzerpe6dotN+O43/JF9qXYP9JflQzNAx5Y4Ec2BjeSfGz3oMCVTBL4zbiFXvgQ6ScYXb28Y70oIcjlEJqGfm3Kc05wKYw06L/TkX33P2Jm+CeKfXiDhDHHPaHUwTRevis+bNLi7pRUkhyEMKEd0Sd8/o+YJC9x0IeliQGGQ+txH6kb6o+/eZRtDGlZ3cDVBFuk6uXsYNEiS6w5KYsWlGdi+YYe7Y2vlxGHY37umsQdpY53dLvtQvDZONKf/qxWHjRiPR2eNn/7hW28zCn43HPyNmUeWOe/v3q9WkM8n3mIvxmSdJLPM/sUoXv7G2nZgnyyPCWuWv6Rs7xtdMU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(52116014)(376014)(18002099003)(22082099003)(38350700014)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(6133799003)(56012099006)(11063799006)(5023799004)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?+n7rtTT9rzpmav6SdWmew7wI1MuFtZ0JoxMnMs4mHRB6kS8kCszjqgwfK4?=
 =?iso-8859-1?Q?guJFfB6bq/pMkVm7SqXH1GmsGBUF5tzUJ3+b6erolcHPfuGc5HrsBl0aDb?=
 =?iso-8859-1?Q?PX7q131cjCrzQksEXKkWpH/RFL0LW+C2QtcNaPxiBE1IE/uRsZHMi2A7eX?=
 =?iso-8859-1?Q?jSyHSAjCxw2P/NFz18dy15LnViY9psyX2qCisV0jOmcZdM2QGUHViGWl7p?=
 =?iso-8859-1?Q?Vzc/WfdHkkxMc4+wVF2pV3ROoEMPzrwA6LC8XmEKqUb/a+B3hsO19SIG5F?=
 =?iso-8859-1?Q?WjloZndpzerbMiRtRg3IV439AxQininCFPG7stm3pFz4sj04SkkKRkgEBM?=
 =?iso-8859-1?Q?SUvX/0301ficMcjD1TxrB+yYyYbK//8IyTwjB0lsMjbyDL6wJeCEoiunWL?=
 =?iso-8859-1?Q?0pgCM/RGRCTQoxcz6ln5ltAhpxUGr3vOQAYjKdwlBW1D32a+0Wp2dzjJSG?=
 =?iso-8859-1?Q?myt2riysr4uEftzW3GFFNk6/XqUk/qUwlQ7fJ7nuefe8h5O+7FUGeIJaTA?=
 =?iso-8859-1?Q?fOuFenjz2K976JXrzuXOsq9fLB4AeicOZMHXA5voCbTvgnZwnCrPbV5jo6?=
 =?iso-8859-1?Q?UvXuVBX2/aGNJJxAyA4LLy656fEcbBrR7YcrIpMZ3FewcHbx1kRvRCLTZR?=
 =?iso-8859-1?Q?0NprEGxDzF9X1jZvSrBKgAKyOzlqm3ksTXrkVBH2agZ5p2ywuGvAoeEjdi?=
 =?iso-8859-1?Q?92/xL+XjpBQty+UPEb1nE+4wIEFfi/akd8KtIvFXQo4Ir/mMO6+kySuofm?=
 =?iso-8859-1?Q?es+2BeQ9nXhbCLKWqTgYN/hUaa7nyBSvmvMfCxBpfD2B7aeRgwRdIHhG/t?=
 =?iso-8859-1?Q?AU//6A5k0ZvmNGovd41GG3bwN0ieflvAXpSaiX7CNI7ChoJtQJW94Lg+yr?=
 =?iso-8859-1?Q?8qpbHVkPwG45+gOe7db4DuMnFcITkgPfI99+oIfrgnhAdky4Qfj5V9WsYp?=
 =?iso-8859-1?Q?yfl1B/y+EJmcFWUyacOc9A0H70LNSryDQaMZP6rRC6MjUj7ojhR40VaD1i?=
 =?iso-8859-1?Q?OBTtudgqqRpDyxR9oSVBnCyy+rUqABZmMx9pNc9JeGXv/XIwNNIbL3drHR?=
 =?iso-8859-1?Q?OMrQF4sbzMhOTDMpp9gRr6/JGLm8+HJrIspH/C14TrMouOL6eVaRwae8dJ?=
 =?iso-8859-1?Q?7J1c/AU51yshJL+zgxgTzaBUvalaG2rTGRKEr0J+j6e3ah9ZPXu4ncZRoa?=
 =?iso-8859-1?Q?sqxaT1IIRLlJW8G+pUbkRFgnF5O0tYi0uX4YiROOncU4COuFDnJqoFMSQF?=
 =?iso-8859-1?Q?aP3+GDR0unc+DrIX1al0Y/0FJcjgILSn+eKs4n5tNpboeaJzylRxhOirDe?=
 =?iso-8859-1?Q?qe2YzDW2ssQOvgMkye/LZq0E0vgmAbFIueUdgk/wolavwVzFcDFVPetUkc?=
 =?iso-8859-1?Q?hfDFlm4LtUvjYtlbpTfxYQODMqXrmg/Fi6wE4G4wQgvbL45zUT+AZ7E07S?=
 =?iso-8859-1?Q?KpI9TLRkvhG9fWxbNLqjCzvSBQ2WwSPvQqZc/hHSNwxtTBPluqxA8uLbT2?=
 =?iso-8859-1?Q?D/0QKHkyouHTy3rS06ceiHDY/SupFgllWQvUNgVYZYHOACRsUIibc3+dST?=
 =?iso-8859-1?Q?ShUUF/dBGoL+mNuGGWLhcsSQneKADUPXzEJZ0e4cc7s5mCIXny6wJFBNlx?=
 =?iso-8859-1?Q?6p2dCU741ZeHHM3zPdqe41Ks8CC5nXTOHkjnlvZTr+iivr00q0R3/+LUv9?=
 =?iso-8859-1?Q?XFU92KpCCCdKRwHHQs0h2dpKUIGHviefXsRAd5hO2x40hXWBr02gwib31o?=
 =?iso-8859-1?Q?JNZh0WLvksyN8Hs8BTRnotbNprquviNhDpKTII7aUQc1X2rp4/n9gm7TAp?=
 =?iso-8859-1?Q?s/hS0gXMBx1pbnP/QHewe7XJfcQHvcCuldjLoByM8pedVTczt014?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eb16b105-1a4e-41e6-33c6-08df5d350f93
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:30:58.7219 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jL//hvuTHC+e5CSW3OR62al38tULZ0jOiFzzNzLo+KQ0RAaKIhHGPQzPHPICmb+CM/JF5QJoxSoG3Pz+inI6l8gnuPDQAYMHSu2ygpnCyP3zrqDLx9XoulWug6f4aKk+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16302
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

On Fri, Dec 18, 2026 at 11:50:11AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] drm: renesas: rz-du: missing PM and shutdown device links for
>   component DUs
> - [Medium] drm: renesas: rz-du: UAF racing rzg2l_du_shutdown() with
>   slave unbind
> - [Medium] drm/renesas/rz-du: UAF via TOCTOU in
>   rzg2l_du_instance_remove()
> - [Medium] drm/renesas/rz-du: overbroad encoder possible_clones across
>   disjoint CRTCs
> --
> 
> commit ddb3d4d07aab6e65d87718978a5f09967acb4f1e
> Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> 
> drm: renesas: rz-du: Support several DU instances in one DRM device
> 
> This commit adds the RZG2L_DU_FEATURE_COMPONENT flag and uses the component
> framework so multiple DU instances can share a single DRM device, with the
> first available DU instance acting as the master.
> 
> > diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
> > index 1cc1fc9d0bec3..68f30aaf2f35a 100644
> > --- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
> > +++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_drv.c
> 
> [ ... ]
> 
> > @@ -178,9 +182,28 @@ static int rzg2l_du_instance_init(struct device *dev, struct drm_device *ddev)
> >  	if (IS_ERR(rcdu->mmio))
> >  		return PTR_ERR(rcdu->mmio);
> >  
> > -	return rzg2l_du_modeset_init_du(rcdu);
> > +	rcdu->index = ddev->mode_config.num_crtc;
> > +
> > +	ret = rzg2l_du_modeset_init_du(rcdu);
> > +	if (ret < 0)
> > +		return ret;
> > +
> > +	if (WARN_ON(drm_crtc_index(&rcdu->crtcs[0].crtc) != rcdu->index))
> > +		return -EINVAL;
> > +
> > +	return 0;
> >  }
> 
> [Severity: Medium]
> Does rzg2l_du_modeset_init_finish() now advertise invalid possible_clones
> masks when multiple DU instances share a DRM device?


This is the same approach used by the rcar-du driver, which sets all bits
in possible_clones for every output encoder even though, on SoC like
enesas,du-r8a7795 the routing tables assign the outputs to disjoint
CRTCs:

In particular for enesas,du-r8a7795 we have 4 CRTC supported:

[RCAR_DU_OUTPUT_DPAD0] = { .possible_crtcs = BIT(3), .port = 0 },
[RCAR_DU_OUTPUT_HDMI0] = { .possible_crtcs = BIT(1), .port = 1 },
[RCAR_DU_OUTPUT_HDMI1] = { .possible_crtcs = BIT(2), .port = 2 },
[RCAR_DU_OUTPUT_LVDS0] = { .possible_crtcs = BIT(0), .port = 3 },

And on rcar_du_modeset_init() we have the same behaviour as in this
code:

	encoder->possible_clones = (1 << num_encoders) - 1;


There is no functional impact, as possible_crtcs is still enforced. For
instance, cloning LVDS0 (CRTC0 only) and DPAD0 (CRTC1 only) on RZ/G3E:

  modetest -M rzg2l-du -a -s <lvds0>,<dpad0>@<crtc0>:1920x1080

is rejected by drm_atomic_helper_check_modeset() with -EINVAL, as DPAD0
can't be driven by CRTC0.

> 
> drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c:rzg2l_du_modeset_init_finish() {
> 	...
> 		encoder->possible_crtcs |= route->possible_outputs << rcdu->index;
> 		encoder->possible_clones = (1 << num_encoders) - 1;
> 	...
> }
> 
> With distinct rcdu->index values per DU instance, encoders belonging to
> different DU instances have disjoint possible_crtcs masks, yet every encoder
> still gets all encoder bits set in possible_clones.  This violates the DRM
> encoder contract and tells userspace KMS clients that encoders sharing no
> CRTC can clone a CRTC together, causing cloned modesets to fail with -EINVAL.
> Restricting possible_clones to encoders with overlapping possible_crtcs would
> avoid this.
> 
> > +static int rzg2l_du_instance_bind(struct device *dev, struct device *master,
> > +				  void *data)
> > +{
> > +	return rzg2l_du_instance_init(dev, data);
> > +}
> 
> [Severity: High]
> Can system suspend, resume, and shutdown run out of order for component DU
> pipelines because no device link makes master a consumer of dev?

Good catch. The VSP device link should use the device handling PM and
shutdown, in this case the right ones should be now rcdu->ddev->dev rather
than rcdu->dev.

Then we should do:

-vsp->link = device_link_add(rcdu->dev, vsp->vsp, DL_FLAG_STATELESS);
+vsp->link = device_link_add(rcdu->ddev->dev, vsp->vsp, DL_FLAG_STATELESS);

With a single DU instance the two are the same. I'll fix it in v12.

> 
> Only the master DU sets its drvdata to ddev, so rzg2l_du_pm_suspend(),
> rzg2l_du_pm_resume(), and rzg2l_du_shutdown() are no-ops on component DU
> devices and the master drives PM and shutdown for all CRTCs and VSPs.  The
> component framework does not create device links between master and component
> devices, and rzg2l_du_vsp_init() still passes rcdu->dev instead of
> rcdu->ddev->dev to device_link_add().
> 
> If a component DU's VSP suspends before the master DU, vsp1_pm_suspend()
> force-suspends it and asserts reset while the secondary CRTC is still active,
> causing the master's subsequent drm_mode_config_helper_suspend() to write VSP
> MMIO registers in reset.  If the master resumes before the VSP,
> vsp1_du_enable() fails with -EACCES, which void rzg2l_du_vsp_enable()
> ignores, leaving the secondary CRTC non-functional after resume.
> 
> Adding a stateless device link with master as consumer of dev in
> rzg2l_du_instance_bind() (and deleting it on unbind) would enforce the
> required PM and shutdown ordering.
> 
> [ ... ]
> 
> > @@ -243,13 +274,106 @@ static int rzg2l_du_drm_init(struct device *dev)
> >  	return ret;
> >  }
> >  
> > -static void rzg2l_du_drm_fini(struct device *dev)
> > +static void rzg2l_du_drm_fini(struct device *dev, bool has_components)
> >  {
> >  	struct drm_device *ddev = dev_get_drvdata(dev);
> >  
> >  	drm_dev_unregister(ddev);
> >  	drm_atomic_helper_shutdown(ddev);
> >  	drm_kms_helper_poll_fini(ddev);
> > +
> > +	if (has_components)
> > +		component_unbind_all(dev, ddev);
> > +
> > +	dev_set_drvdata(dev, NULL);
> >  }
> 
> [Severity: Medium]
> Can rzg2l_du_shutdown() on the master DU race with unbinding a component DU
> and hit a use-after-free on ddev?
> 
> Previously rzg2l_du_drm_fini() only ran from rzg2l_du_remove(master) under
> device_lock(master), serializing it against device_shutdown().  When a
> component DU is unbound via sysfs, component_del() invokes
> rzg2l_du_master_unbind() under device_lock(slave) and component_mutex without
> holding device_lock(master):
> 
> CPU0                              CPU1
> device_shutdown(master)           unbind_store(slave)
>   device_lock(master)               device_lock(slave)
>   rzg2l_du_shutdown(master)         rzg2l_du_remove(slave)
>     ddev = platform_get_drvdata()     component_del(slave, ...)
>                                         lock(&component_mutex)
>                                         take_down_aggregate_device()
>                                           rzg2l_du_master_unbind(master)
>                                             rzg2l_du_drm_fini(master, true)
>                                               component_unbind_all(...)
>                                               dev_set_drvdata(master, NULL)
>                                           devres_release_group(master, ...)
>                                             drm_dev_put(ddev) /* frees */
>     drm_atomic_helper_shutdown(ddev)
>       <-- use-after-free
> 
> Because platform_get_drvdata() does not pin ddev and takes no lock shared
> with component_del(), CPU0 can call drm_atomic_helper_shutdown() on a freed
> drm_device (or after component_unbind_all() has released the component's
> devres resources).  Note that rzg2l_du_master_unbind() cannot take
> device_lock(master) under component_mutex without creating an ABBA deadlock
> against rzg2l_du_remove(master), so a dedicated lock protecting drvdata and
> teardown/shutdown (or taking a drm_device reference under such a lock) is
> needed.
> 
> [ ... ]


This requires unbinding a component DU (e.g. through sysfs) while the
system is shutting down. 

I'm seeing the same pattern into the following component based drivers:

 - drivers/gpu/drm/rockchip/rockchip_drm_drv.c [1]
 - drivers/gpu/drm/mediatek/mtk_drm_drv.c [2]
 - drivers/gpu/drm/sun4i/sun4i_drv.c [3]
 - drivers/gpu/drm/imx/ipuv3/imx-drm-core.c [4]
 - drivers/gpu/drm/exynos/exynos_drm_drv.c [5]

In these driver we can see that .shutdown() handlers call drm_atomic_helper_shutdown()
on the DRM device taken from drvdata, without holding any lock against the aggregate
device teardown.

I'll keep aligned with these.


[1] https://elixir.bootlin.com/linux/v7.4-rc4/source/drivers/gpu/drm/rockchip/rockchip_drm_drv.c#L489
[2] https://elixir.bootlin.com/linux/v7.4-rc4/source/drivers/gpu/drm/mediatek/mtk_drm_drv.c#L1239
[3] https://elixir.bootlin.com/linux/v7.4-rc4/source/drivers/gpu/drm/sun4i/sun4i_drv.c#L421
[4] https://elixir.bootlin.com/linux/v7.4-rc4/source/drivers/gpu/drm/imx/ipuv3/imx-drm-core.c#L315
[5] https://elixir.bootlin.com/linux/v7.4-rc4/source/drivers/gpu/drm/exynos/exynos_drm_drv.c#L353


> 
> > +static void rzg2l_du_instance_remove(struct device *dev)
> > +{
> > +	const struct rzg2l_du_device_info *info = of_device_get_match_data(dev);
> > +
> > +	if (info->features & RZG2L_DU_FEATURE_COMPONENT) {
> > +		if (!rzg2l_du_is_master(dev, NULL)) {
> > +			component_del(dev, &rzg2l_du_instance_ops);
> > +			return;
> > +		}
> > +
> > +		component_master_del(dev, &rzg2l_du_master_ops);
> > +	}
> > +
> > +	if (dev_get_drvdata(dev))
> > +		rzg2l_du_drm_fini(dev, false);
> >  }
> 
> [Severity: Medium]
> Can recomputing rzg2l_du_is_master() from live DT state here skip master
> teardown and cause a use-after-free when a DT node is removed dynamically?
> 
> Under CONFIG_OF_DYNAMIC, __of_changeset_apply() marks a node disabled or
> detaches it before of_platform_notify() destroys the platform device and
> calls rzg2l_du_remove().  When rzg2l_du_instance_remove() then calls
> rzg2l_du_is_master(dev, NULL), for_each_available_child_of_node_scoped() no
> longer finds dev->of_node as the first available matching child and returns
> false.
> 
> The master then takes the component branch, hitting WARN_ON(!component) in
> component_del() and returning without calling component_master_del() or
> rzg2l_du_drm_fini().  Subsequent devres teardown frees the devm-allocated
> component_match and drops the drm_device reference while the DRM device is
> still registered and the aggregate_device stays on the global list.
> Recording the probe-time role in per-device state instead of re-querying DT
> on remove would avoid this.

This only happens if the DT changes at runtime so that the master is no longer
the first available DU instance.

As faras I can tell, nothing modifies the DU nodes at runtime, so I don't think
this is a realistic scenario to handle here.


Kind Regards,
Tommaso

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com?part=11
> 
