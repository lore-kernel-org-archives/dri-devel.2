Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AC0606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 03:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=QHd8n7vW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E6EF10E154;
	Wed, 30 Dec 2026 03:24:21 +0000 (UTC)
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazon11012066.outbound.protection.outlook.com [52.101.66.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E55110E154
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 03:24:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dg+lMXiFzDyVhmXewmCwOcbpXThlweXDbemOU8RIddz6nIwvRGJymc9v2BOq73FRrSaa9WrB77//mZmENAYYL0D89+Q/DHQGeVCj1X+UJ5FlN++56eSPH3BUThz2BOCQ2RZW5tVbADTHI0xweEkCZlsmYyIjEypdkxDPM65/2P7FYKaymuaTgTAcH2FbEG3JADcSt68RuypMVxVzc/Bcaknyjg1+OHRCuqtyxLFj8LCh1JN1BOT/MQvnMH3adgxVz4ZiXePXeJhFJIuoNb/RZ6+/9MCfTEvC9vTvgiq/bN1BomFF9Bvvf0phxl3FY70HMOJIQDpT5F3t7B9ObtoYew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RBAGDQC/VwQ781MLGyi4nuKnM2KROPaHnTG78I3JZk4=;
 b=mYKv74qiYYSPM+nxUTs+c2Btc+PlxzWpYuxXDtrtopBhTWWl6yWeeOOP4IMwqMaT8h8zHBt0+ECtdpuyz/asg50epxopa+cDREtYyC2ra75S8UAr8soicD2VENZsMdyGXwcprEx276ogNJXzdv4lFMAeOaBbgKAIarii0s47X5fsnh4RQfSaBjZWgtuCsgUht+CMzahaGY+OoLaJ0RLA6Zlh+Y1yLBQYuZ9X/9bdMNolMOLKZEAADvdnltc5x8hXJOcrl/HoUSjyvgHDhJoR6C19SeEsYhyGq6sezHNNkaH2Nsk28nTftafEopWG80XUn55FvwDT531yWyeY252Izg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RBAGDQC/VwQ781MLGyi4nuKnM2KROPaHnTG78I3JZk4=;
 b=QHd8n7vWo/369Wz2+gtIVpdKCPOgEhgqut9R4wfOZkRcLLmxW4dLTtx7+dQePbn7Q6/OBFrrKsNK7tBQzbYERxNhRyl6j7hga72sIyUP4nsMSXGnmrzY8wGBODqHvjgC80akBJwSQ4qBIjIZ4UtSr6akppq+dZC2bjIeyO8yBGOqqxXFbU/jmCAL20NLtBr6LF4Hl7rRJuXQRNHDBR9AP7J4IeB9UeVKMs/lC6Pk4VukS0yMGLJstJF3w9KIhTuCpOLpeAnMW3yWTn81U/5h47bRARAo9oVaaHCGom088fLBT1M8mkiHJo5/ak7XQJjRSAFR5MZDU85VOA2Z6uJl+w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from MI9PR04MB350878.eurprd04.prod.outlook.com (2603:10a6:290:c0::7)
 by VI1PR04MB7168.eurprd04.prod.outlook.com with HTTP via P2P;
 Wed, 30 Dec 2026 03:24:08 +0000
Received: from MI9PR04MB350878.eurprd04.prod.outlook.com
 ([fe80::8537:1cdd:6c49:6151]) by MI9PR04MB350878.eurprd04.prod.outlook.com
 ([fe80::8537:1cdd:6c49:6151%4]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 03:24:08 +0000
Date: Wed, 30 Dec 2026 11:26:04 +0800
From: Liu Ying <victor.liu@nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Chen-Yu Tsai <wenst@chromium.org>, linux-sunxi@lists.linux.dev,
 imx@lists.linux.dev, dri-devel@lists.freedesktop.org, Frank.Li@kernel.org
Subject: Re: [PATCH RFT v4 4/5] drm/imx/dc: plane: Switch to
 drm_fb_dma_get_gem_clipped_addr()
Message-ID: <azR5zPf55vINvH14@raspi>
References: <20261126071314.253890-1-wenst@chromium.org>
 <20261126071314.253890-5-wenst@chromium.org>
 <sashiko-outbox-234954@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-234954@kernel.org>
X-ClientProxiedBy: SG2PR01CA0195.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::17) To MI9PR04MB350878.eurprd04.prod.outlook.com
 (2603:10a6:290:c0::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI9PR04MB350878:EE_|VI1PR04MB7168:EE_
X-MS-PublicTrafficType: Email
client-request-id: c43cb56a-c9dd-44d1-926d-d6d8dfbaa66a
request-id: 7e3615b9-ca1c-4dfe-2f81-08df66245d89
X-MS-Office365-Filtering-Correlation-Id: 7e3615b9-ca1c-4dfe-2f81-08df66245d89
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|19092799006|366016|23010399003|1800799024|11063799006|56012099006|4143699003|18002099003|22082099003|261026140227099003|261028144727099003|261009221227099003|261022105027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Giv1ThLn0dmSBUS4MTwJuSveTxd/duQQmR3KFB58OyHNpOxUerWTLFz84rlKzSD4B6x9iz96Az2GqCxos4dwWABOtbqY4pcoslCZ5yZDdwpWPAZNSEC7F1k9SnezzFm9/6NbDEZHPs+138g/0FHJludGkSdWTVG56ii2FcdlFqRP4YmL8QvTVnPv9l2ItfNGLPatmonGcDLdOUee+Ettdseiyg0VAia32yzMY2I9wnDTSQbbhLFPOeiKy/DGiPpV6zZZMijvvH2qEkGGzoo0ZeOZ9xL2vrOGAvKwCiaNglrVAL/AoDZoIaovPm0Pa3PrAZgNxlkxUpqnHAL8GtpyfdB81Pk0WKpyEW3y+GKD9UfIt8OcH3zcW3G1BZHfKra9yayUgpv5oUWNI158KoJvFKneGwly6xoDmFeREJZv+50z+43Sj/sJjNpMDYVzmzWG3CcAZWPjrF6RKjwhHh5cPwJp2xXnvntxOoNiVuBXRv3POG3kHjtKcNL+i3dimk8o/8WqaF1BoxraiJI2w0vkoDZhC/g9lXnpUn5lWV1n+FcQ6UUqBHU7d0GxbnWeda6JsmRFjRD2sx/EF5AZXuFmjp5oBhlTPCZK7hkgq7HknDk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261009221227099003)(261022105027099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?NelqSbcTq7Px+nHRTeS/GUeXzXJ7Iqr58v2MWktkFhKmQcV5MEs2XA0C6e?=
 =?iso-8859-1?Q?15v10BYt9NYTfCfQw43kbrB5yWVdCHIIyW9vRprjMzodt5wKmqq6Fmwyts?=
 =?iso-8859-1?Q?k6SII0iRUzofvTyKPsvuwQLr/WJwHfzMQpLxYTDzwt8GSLT/YwYWDCk04f?=
 =?iso-8859-1?Q?MwUXSqa4pwXPHvzb5ytlMDcRpDOeTU1GamPMrMzy8DtBip/CLDgeTn+mt7?=
 =?iso-8859-1?Q?CQJzvQLHWrAimildpK1nH4Soh/zHxvAYEyvNx5IkLke2dBWLggWqxD1Jra?=
 =?iso-8859-1?Q?d3z7Ztc66lDcpXZqYh6P2KVfxu/vkNEQbjuEmpBXj5WdYj8nod6xzkVFhK?=
 =?iso-8859-1?Q?1ViyR0OzwOg551OJK6hzeL/Qzhcvyju2XXOnMisv4Ql02g5sOR+DMbjk+w?=
 =?iso-8859-1?Q?W8uEg2vogo+Z8t838yYKMqnqNfh1g6Jfzp5R4b2B7h/Q7UDxeRciQAP0vS?=
 =?iso-8859-1?Q?0W93uT7rX141iu1xTa8Hp+mjiJ7DYgqK4PEIRwf8pQBv4HmFV3WekSbQVJ?=
 =?iso-8859-1?Q?kqXqhd71chyXwwleJv2yIOsuzYip+FE4S2nUWan4c2soRk+O37jLjwZ3AC?=
 =?iso-8859-1?Q?ecr2W7bttnCHzeJ8pk/2hh3cKxdXzDUQ+1WnDE7Q5+RhqEMtFup3BuYXQz?=
 =?iso-8859-1?Q?Va6klENVan1r6Vrr8bvQWjU2/p7VWavfRRuiNxTkwC2P7tAS5OQqTFpjNA?=
 =?iso-8859-1?Q?Dg05K+NF2HsvrRgER6y1H7IVPix+IHscUHIlNcRTKMb8PRN8esjd8827Sw?=
 =?iso-8859-1?Q?CzrdfAK20iBi9JngsIf09uVkXDQ4kMnFIkaikAJIchScTL8N0IOwGn+prr?=
 =?iso-8859-1?Q?MIT3kwbKhPw3rbRf8AGTxx5ci0O+pk2iLXn7xB2cJXpU0zNveRZAUFcl3q?=
 =?iso-8859-1?Q?lvDodZGhU2m5y5SrECwxRWJPcdBvfKJNa7XefAYzC1WE5+kz2LGlLzn030?=
 =?iso-8859-1?Q?kSH5AJ5tQ2kE7HScwea6OWUVv33cXjdKsS1aMmWqcDQ0i6CYNRcyArozng?=
 =?iso-8859-1?Q?ogQIb3YPkdrxEXtzh5qOnKjlUJzTHeB8TV2uicR0RaMLg1P8Kglns7xy1q?=
 =?iso-8859-1?Q?KdkQF4Axw7RzSRrhW7wxOveFRDoueDoHMLTTnxudO4R+aDulFKYOw9tfIC?=
 =?iso-8859-1?Q?SEk2MeJ8+5ybCy2RhYlpqz/9XUfQHdt+NfHIT9eK8A4+28eKXAX6r58L5O?=
 =?iso-8859-1?Q?WQhBAJ1E0xhipVH+v+XzaJdpXm6mYY/rY1Ziq15793FU0L/FFRPm6puLaQ?=
 =?iso-8859-1?Q?wnlGN7SKH0tvWV6NHO2fv6BqUC3DqBf2wlKoIKsrPlLBcj+ooqPFB0mAxu?=
 =?iso-8859-1?Q?16q+uYFckfRY6na21V8Ibbzpdzkug5EwjGGIsDtPTWEuREtdiGcyI1fuCQ?=
 =?iso-8859-1?Q?5eJFaEEJxO3V10pO2rljZWMiwvUwTz4pib5EaFaAR44LOf5C3ko8LkFJBQ?=
 =?iso-8859-1?Q?KEuf/eXA0v0O7cwDcSruXj5udS7GgGBKtURxZKlE0NapE8UrDCOGbOe9+t?=
 =?iso-8859-1?Q?ALxg8qovsBJQfnaIldktKNc4JnHVekT4jauVwrYhYXOCdvmqlYAK22F0Oj?=
 =?iso-8859-1?Q?750NIpQ4g5Ezfjp+fX04lXb287n9yA+GCw8c/KuXk6KGHIUtnfHE/KT4Dn?=
 =?iso-8859-1?Q?Z43BKTp8XnvdXP5fNHWo9bdzzHQ5oLE58/NyH2K5z634O9f9hTL2bfl97Y?=
 =?iso-8859-1?Q?/ydsxS6EilWTu+zo04+S7aX4kPjQUcNqPSao8nPAbcI6EQqp04RE9WIblO?=
 =?iso-8859-1?Q?zRRLPykWIsBmfv+oyL7sgzS8Ttquw4UFXuq3Ed7OmsodGqyrZVbovLznko?=
 =?iso-8859-1?Q?AkhVElRJNw=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e3615b9-ca1c-4dfe-2f81-08df66245d89
X-MS-Exchange-CrossTenant-AuthSource: MI9PR04MB350878.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 03:24:08.6324 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JLWTqZ3M9aW1fLTLJPyzEtrzoVE0Lnm6oX4dMjQWipDEqnKsCaVd07JW2Ny8IUYmknbo1oA/PKok/zRP4vy2aA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB7168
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
X-Spam-Status: No, score=-8.7 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 07:27:24AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/imx/dc: off-screen plane programs out-of-bounds DMA
>   address and 0 size
> --
> 
> commit cf4b0408a88e14e3a67afb3b4cd1719d2796a174
> Author: Chen-Yu Tsai <wenst@chromium.org>
> 
> drm/imx/dc: plane: Switch to drm_fb_dma_get_gem_clipped_addr()
> 
> This commit switches dc_plane_check_fb() and dc_plane_atomic_update() to
> drm_fb_dma_get_gem_clipped_addr() so the framebuffer DMA base address uses
> clipped source coordinates.
> 
> > diff --git a/drivers/gpu/drm/imx/dc/dc-plane.c b/drivers/gpu/drm/imx/dc/dc-plane.c
> > index 62dd0576fadcb..35eb5039f5acf 100644
> > --- a/drivers/gpu/drm/imx/dc/dc-plane.c
> > +++ b/drivers/gpu/drm/imx/dc/dc-plane.c
> > @@ -65,7 +65,7 @@ static int dc_plane_check_max_source_resolution(struct drm_plane_state *state)
> >  static int dc_plane_check_fb(struct drm_plane_state *state)
> >  {
> >  	struct drm_framebuffer *fb = state->fb;
> > -	dma_addr_t baseaddr = drm_fb_dma_get_gem_addr(fb, state, 0);
> > +	dma_addr_t baseaddr = drm_fb_dma_get_gem_clipped_addr(fb, state, 0);
> >  
> >  	/* base address alignment */
> >  	if (baseaddr & 0x3) {
> > @@ -146,7 +146,7 @@ dc_plane_atomic_update(struct drm_plane *plane, struct drm_atomic_commit *state)
> >  	src_w = drm_rect_width(&new_state->src) >> 16;
> >  	src_h = drm_rect_height(&new_state->src) >> 16;
> >  
> > -	baseaddr = drm_fb_dma_get_gem_addr(fb, new_state, 0);
> > +	baseaddr = drm_fb_dma_get_gem_clipped_addr(fb, new_state, 0);
> 
> [Severity: Medium]
> Can drm_fb_dma_get_gem_clipped_addr() compute an out-of-bounds DMA address
> when the plane is positioned completely off-screen?
> 
> dc_plane_atomic_check() calls drm_atomic_helper_check_plane_state() with
> can_position = true.  When a plane is moved completely outside the CRTC
> bounds, drm_rect_clip_scaled() sets plane_state->visible = false and clips
> src.x1 == src.x2 (up to fb->width << 16) or src.y1 == src.y2 (up to
> fb->height << 16), while drm_atomic_helper_check_plane_state() still
> returns 0.
> 
> Because neither dc_plane_atomic_check() nor dc_plane_atomic_update() checks
> plane_state->visible, drm_fb_dma_get_gem_clipped_addr() computes baseaddr
> at (src.x1 >> 16, src.y1 >> 16), which can point past the end of the
> framebuffer GEM object, and dc_plane_atomic_update() programs that address
> along with zero src_w or src_h into the FetchUnit while enabling the source
> buffer.

This will be fixed by the below in-flight patch[1].
I will push patch[1] first and then push this patch.

[1] https://lore.kernel.org/all/20261103-imx8-dc-prefetch-v9-3-3b985e7636e2@nxp.com/

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261126071314.253890-1-wenst@chromium.org?part=4

-- 
Regards,
Liu Ying
