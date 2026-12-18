Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC728606A684
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=mMZt19sz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 531E3113872;
	Fri, 18 Dec 2026 16:27:30 +0000 (UTC)
Received: from OS0P286CU010.outbound.protection.outlook.com
 (mail-japanwestazon11011059.outbound.protection.outlook.com [40.107.74.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DC73113878
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:27:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K6sGCPJzAuLxhlwfaK/k7QiTQBoOIPRyr1iiKHkDPWAARck3XgJXW+O05R8KD+wVqkhvw/aVdTzvGekK4gcU5HZ+ESIBK8drQbKyBOhZmLTfewjntE/olBF6itMJ7n7DMkUIP5InPtOYnANWrEP9S3od5kZtJXIXcssdm1cl/vHDq3zwX458TwAuIecLVjjPe9kV83ImnnNLlh6i65vGqrIpzZh0Bi0AE9F042Yl+5oal0dwMibd8Qd8VX2a34dUmKKS22lRBlIlZSzhhcrkXf3cRal0ZC6C/IZkinsGb8MA+ABMh9l4b5eJqRDWRk7d/R1vxJxRSXi7aeg0oyBPDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e2fs6An+cAtOHOBoCUXW53LbcffTVGld6F1gWlmRyrQ=;
 b=viEoB6Pon3/QYZkoZcbMwWypSfWbceXLU7wvYqi0WJzXKXJqHkRN3wyOwwwpVsfgLbk7zLT5vdhCjaXtORDVPpdKmgH+zy/n1hm7c0+SqRJb98yPaZ9wc0a3QNpOoSPI5PFJCMThYP5spvvLFHQCRt9nFd5+fNxWBSqIcTkK55SET8Ul03h6ctqS13XWeYVk36AYjKp6nXJf2e2sqWfPTrbFIeJrA1D14tN1QZ4tKKUhQrjukg2c9dQ8ri4k9nxojfJBhzF4GerxmStGkq5ZhlU/kF66fgg/pv+mbfi884iD/ba4jf81s/0vH4L3HjYzjuu0ScT2EnZcn/6iFgpfPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e2fs6An+cAtOHOBoCUXW53LbcffTVGld6F1gWlmRyrQ=;
 b=mMZt19sz6YdtEZ94jMIzG8jjnEbdpix/DT/UcsHmAps+NiyybjyvB9Tt3D7NhLIeXcXCl9gDhuRRaj7kNLWRkHeN7ZeAQD6C0uESsNsr3teSZp8yUqGtZaXMqxHO5H0YyUQjEHpKrSVwToVr0oIM/PmSaP6MtoN45qE905KwlvQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYCPR01MB7027.jpnprd01.prod.outlook.com
 (2603:1096:400:be::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 16:27:17 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 16:27:17 +0000
Date: Fri, 18 Dec 2026 17:27:07 +0100
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
Subject: Re: [PATCH v11 07/13] drm: renesas: rz-du: Make the CRTC index
 relative to the DRM device
Message-ID: <ayVdvlp-fup6_v1L@tom-desktop>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <73bd28c65b408c1cd1c4b0fcfebaf0a9f42bc339.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <sashiko-outbox-277497@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-277497@kernel.org>
X-ClientProxiedBy: ZR0P278CA0019.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:1c::6) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYCPR01MB7027:EE_
X-MS-Office365-Filtering-Correlation-Id: 349dd0c2-72c4-4898-6310-08df5d23c7e8
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|376014|1800799024|366016|23010399003|22082099003|18002099003|38350700014|10067099003|260925021911599003|261026140227099003|260925021311599003|260925022911599003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|56012099006|5023799004|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: PVFJb3m8l02QbgwhQX8p6ip+IKdo060p9yvw2268Oq2p68rvbUeUYu9VV8SySTTy0gPPxDFhda7kRVJVeHWQ0zEgEFhtk2+ENtKfe0AP6G1Zypu+H3CVXpegFi8UsZIjYZemuhGFSjCpLJYqV0iBfHTsobkUR9iowiFFvg3XN/4U2JH33nPbxtErMnaMgWvIX30vXnMgPCTnkgs5Oced6bTu3Or8PIX3JkawiQvrL3yFebjU/CwuYGvTyamgnYN5S4vvbYp0M+MpXzZn5vDpax51p4244LiSWRc2rcyGKUPwHjHJL6rUVnrKjoRyfQpg638qjnvDgfjm51Vi2+B1jwUioBBv03nYJjO3KBPlBeM2noQphLuwDCKwttVncr8N1+iODpmbwQYE6xphsOHMtprE3dlcMOwgyVZ9oG0ZYrzcZ6LmQyn+Ogdk1oZobxdP5XFw/DUyAAN5not5CXJ5EItCWLJLqwIAoVWnUCshyx6NYAadiI/dRZXTgfRT5YlgjxI93rYqzPbmkCv8AEMLiMVAV4Xqvg1XTTOq4JhM1e22MI60ESKt6ucBII63ZkYTqTfr7a9X9gRuKaFzjqncrBdgGTMD+STLOlmFb283G6A7NXFgRxlTBrczG3fGsbX7duxOaQdBj2SNGgFIvGhydoAV/c+0qtN27FjMv/pW+iA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(38350700014)(10067099003)(260925021911599003)(261026140227099003)(260925021311599003)(260925022911599003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(56012099006)(5023799004)(4143699003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?QVn3eLlncNtFRphtb7A3aZbyHultBkytvegbtQ9F0PSaQxjUjDVnbN1i+M?=
 =?iso-8859-1?Q?ZnYd//EOjwl4EAToJhTXzD2wS63i2S4c0+FkZf11zXTtR1EdEg/J6+Z9wc?=
 =?iso-8859-1?Q?rtIKLvJgNlL5WjaJjvoPqwOOJxCA4dJ2HZyx99oK0bZ7u0AsMX82SVBnhN?=
 =?iso-8859-1?Q?alZ2LSa52QCPnR/mbZgJFjBJMTw01l9l5ac3CAAjL0Cf49LdijgVJJF3IH?=
 =?iso-8859-1?Q?KQ948LpwLJrOz2N5qMq9c+QVNkI9cw2oL4SbaXAXaBwBCY7B/tSL7zmDS9?=
 =?iso-8859-1?Q?gFJy8kjRbp3lBu2Jnu7vCBtiO02Eyp0UBfx2GeMM9+rd9xiS8f3zTESWDh?=
 =?iso-8859-1?Q?HddQcEM2mjLjnWYhOAGqnPVv5oP/zXmxejXUMX0X0VoLktThAjn+xDFLCx?=
 =?iso-8859-1?Q?CPU5q8vtilnCVRmFNd+t8nxhCZLkBHRFdPq6jYPKC1KkcuaUQPebnKpv/k?=
 =?iso-8859-1?Q?qc7FX1wNkbNAt9Hy1wCyMyHQXBF/wHwsinfFoSmXlkILiKJGFs6H11h2Cu?=
 =?iso-8859-1?Q?kkaFgQeMe4OPnB7CSXLO3IwhPxfbdJ4G3lCmnvBOSttoNNb9mbTcWjTCGa?=
 =?iso-8859-1?Q?UhlSZyeGcVp2hux6CCXkmVMs7u045Al4UePk6cJwisGedAW/CEu35Kqwb3?=
 =?iso-8859-1?Q?IcnzOwSdQDLx/6dXWLNaB6SQDcM1sdZSPqWH3v5bF14GH3fr5eu0ZBnABI?=
 =?iso-8859-1?Q?RcusMZhxUCgkB/YNKcRtgpT27vJvc49OGIfvgmD+fNkISbBPu+edusEdEl?=
 =?iso-8859-1?Q?dwgE8ZMA0CCwoutjkP0KycZCDmaIOzVDu4LwoR+k6eZdPpnDpAbEqUYwuR?=
 =?iso-8859-1?Q?77laQe7YlYUe9OBvP9Hfw0Gpxs5ZVE61vDgmc8NvjeH2EfeGzVxslj4R0Y?=
 =?iso-8859-1?Q?O8LTZT4t5vVF0qxoWxyCaMZNvu59v2CSVxlURHxw/+pKjhsLp5ALYgY80F?=
 =?iso-8859-1?Q?2tsHgzMn4MMtkl+DTOTy04l3PXrJotZfg4J11EVzw9kJ/PMrV0vrkwwCKt?=
 =?iso-8859-1?Q?E/T8si1tG1JI9DXx4kQGfIhntMMryWZD+jniTPAtDJLz3TI+dvNYndFKzz?=
 =?iso-8859-1?Q?k15nye+iTpvPi9N0eLGByboOTlMP9yifJ2EswYXBVry/epUVfBin4evw0V?=
 =?iso-8859-1?Q?FWRs3X1yvZe8SD7DfhQNfUIVD9OiAK1sjCv91hVl6i8S1plTh8ZcaRkfUl?=
 =?iso-8859-1?Q?139dnHBtyuvfiUMpCDdzFxKRB+wxsKEXHyRq86PjnFfrY62dXCYwOw4hY7?=
 =?iso-8859-1?Q?ap4hvgPI3mftVA769qd8IXmz6z20gq7f7chEsR+d/iP4d3KNDwRWwc8bsZ?=
 =?iso-8859-1?Q?6PS2WwGIFhxHMebS9WGhP+x4bdGXtN44bykgGSYzthX5GEfiX5LXBSfMZC?=
 =?iso-8859-1?Q?HQnOVyNHzVDXmlHO3mRWaRP4Xq+PCbG1nJwd7GBHhCQnoKsaGaBOo8zm+A?=
 =?iso-8859-1?Q?MUP1O5cTJnIhKM8NgCDyoGtaMgivqnxh7SSA73DUeOxr8M1GLc5JJ7HziY?=
 =?iso-8859-1?Q?B5ePEbE9g3FKIWBS6961T/mreYgGLqnRDvVs9RjvwREz9bkBtqqAzoa5kR?=
 =?iso-8859-1?Q?DdY8DldIHKc7AsTorNJxy8vAx2lhhSNJMhmaMYzDMZHFB2O2+RjN1sDX3r?=
 =?iso-8859-1?Q?z1IREWivtoYE1xcJ3ShMn8WP/CuP4FtY05H4toR/GElK/cX0ckXk9mmxFY?=
 =?iso-8859-1?Q?8DBa1VyAOdv4SihL8DTz7XJPp9x5hqo/yf/5vxQK86noxg6y9VFV757Kq4?=
 =?iso-8859-1?Q?MUiEUtUQyzUGQ9iMoPFiKacDFEuqca1YMpCYfUUFgHOeGi44iFFNiQDOo7?=
 =?iso-8859-1?Q?tXuDfNWc87sLtu56oefZaqSGUowmshDHgiwi5DNZizG3ElhI1kzd?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 349dd0c2-72c4-4898-6310-08df5d23c7e8
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:27:16.9835 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cQVCP2cvI5PSu0T2UGO39QIzmFF/A9Ud/QbpH3VNV90M93zNcAPPuWfSQk7Yjulo09rrTc+kol1nspeY/LbFeo4ERoG6ShmVhjWxMMTG8KUTrCWXllMf3woxfkn78rkk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB7027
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

On Fri, Dec 18, 2026 at 11:44:55AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm: renesas: rz-du: possible_clones includes cross-DU encoders
> --
> 
> commit 0222fa0c962a0b03be428fb4b8bd8f41a06737d3
> Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> 
> drm: renesas: rz-du: Make the CRTC index relative to the DRM device
> 
> This commit adds a CRTC base index field to struct rzg2l_du_device and
> offsets the VSP crtcs_mask and encoder possible_crtcs bitmasks by it in
> preparation for sharing a DRM device across multiple DU instances.
> 
> > diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> > index 67690a5926d81..ab99c17edf58c 100644
> > --- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> > +++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> 
> [ ... ]
> 
> > @@ -481,7 +481,7 @@ int rzg2l_du_modeset_init_finish(struct drm_device *dev)
> >  		const struct rzg2l_du_output_routing *route =
> >  			&rcdu->info->routes[renc->output];
> >  
> > -		encoder->possible_crtcs = route->possible_outputs;
> > +		encoder->possible_crtcs = route->possible_outputs << rcdu->index;
> >  		encoder->possible_clones = (1 << num_encoders) - 1;
> >  	}
> 
> [Severity: Low]
> Should encoder->possible_clones also be restricted when multiple DU instances
> share one DRM device?
> 
> Setting possible_clones to (1 << num_encoders) - 1 marks every encoder on the
> DRM device as cloneable with every other, even with disjoint possible_crtcs.
> On RZ/G3E, LVDS0 on du0 (CRTC 0) and DPAD0 on du1 (CRTC 1) share no CRTC, yet
> drm_mode_getencoder() advertises them as possible clones to userspace.
> 
> Computing possible_clones per encoder from the encoders whose possible_crtcs
> overlaps its own, once all possible_crtcs masks are set, would avoid
> advertising impossible cross-DU clones.

This patch is in preparation for supporting RZ/G3E, where two DU instances
share one DRM device (du0 and du1 share the same drm_device).

this patch records in each DU instance (rapresented by struct rzg2l_du_device)
the index of its first CRTC within the DRM device (rcdu->index) and offsets the
possible_crtcs masks by it.

At this point of the series a DRM device still has a single DU instance
and rcdu->index is always 0, so all encoders share the same CRTC and
setting all bits in possible_clones is fine.

Multiple DU instances per DRM device are introduced in patch 11/13
Please check my comments there.

Kind regards,
Tommaso

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com?part=7
