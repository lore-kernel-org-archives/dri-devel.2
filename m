Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71702606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 13:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=jzEoIFIm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DFB9D10E105;
	Mon, 28 Dec 2026 13:42:59 +0000 (UTC)
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com
 [213.167.242.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F12D210E38B
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 13:42:52 +0000 (UTC)
Received: from killaraus.ideasonboard.com (81-175-209-152.bb.dnainternet.fi
 [81.175.209.152])
 by perceval.ideasonboard.com (Postfix) with ESMTPSA id C8A322E0;
 Mon, 28 Dec 2026 14:39:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
 s=mail; t=1798465193;
 bh=PGsCre9PwFUzidZkvgpBcR12kiE9FHnUFfygAsTheNA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=jzEoIFImzi3GFD4ZDOjdOw1qLx2trF8eORzpLc7TLySDcEyEqzafQTQQLKNlSWZTx
 UXpRdsFfeLKOz1bukkQMJnrCvuUf/korVHK6zoMmFGzR8oit64l76QvFOuBKnKUnzy
 GeMu1yyi0LheOvgWcMRHRHuGhrfGHvjNreIhJZMM=
Message-ID: <57a697bbd9b5b0e7459771184e9c8489@killaraus.ideasonboard.com>
From: laurent.pinchart@ideasonboard.com
To: Bingxian Yan <yanbingxian86@gmail.com>
Cc: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 Michal Simek <michal.simek@amd.com>, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/xlnx: zynqmp_disp: use clipped plane coordinates
Date: Mon, 28 Dec 2026 15:42:40 +0200
In-Reply-To: <CAKoTxXPtHG3ch7qytx-D_fdKm=aZesh+-BL8qC7=YzGoUx-6VA@mail.gmail.com>
References: <CAKoTxXPtHG3ch7qytx-D_fdKm=aZesh+-BL8qC7=YzGoUx-6VA@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

This is an automated reply.

You have sent a patch or bug report that appears to have been generated
by an LLM. The commit message, code and/or problem description show
little to no real understanding of the issue and changes being proposed,
and lacks adequate testing on real hardware.

Such patches or reports require a large amount of work to handle. They
rely on maintainers to propose - and often even implement - a proper
design. The probability that the author will learn from the experience
to improve their future contributions is close to zero.

As a result, to make good use of maintainer time and keep the kernel
development process sustainable, your contribution has been rejected.

If you believe the change you proposed is important, take time to study
the problem, learn, and develop a solution without AI assistance.
Answering this e-mail or generating a new version of a patch by feeding
this reply to an LLM will only result in your e-mails being ignored.

Please note that if your patch attempted to address an important
problem, maintainers or other contributors can submit and merge a
similar or entirely different fix without crediting you.

Your contributions to the Linux kernel will be welcome if you genuinely
desire to invest your time and learn. If you however persist wasting
maintainer and reviewer time, your e-mail address will be added to my
block list.

Thank you,

Laurent's mail bot

On Mon, 28 Dec 2026 05:13:37 -0800, Bingxian Yan <yanbingxian86@gmail.com> wr=
ote:
> zynqmp_disp_layer_update() computes the DMA dimensions from the raw CRTC
> width and height and starts from the unclipped framebuffer address.
> Plane clipping from drm_atomic_helper_check_plane_state() is stored in
> state->dst and state->src, so a plane larger than the CRTC still fetches
> the full requested rectangle.
>=20
> Use the clipped destination dimensions and
> drm_fb_dma_get_gem_clipped_addr() for the DMA descriptors.
>=20
> Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
> ---
>  drivers/gpu/drm/xlnx/zynqmp_disp.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/xlnx/zynqmp_disp.c
> b/drivers/gpu/drm/xlnx/zynqmp_disp.c
> index 0753236b9546..70621e62fce5 100644
> --- a/drivers/gpu/drm/xlnx/zynqmp_disp.c
> +++ b/drivers/gpu/drm/xlnx/zynqmp_disp.c
> @@ -1165,10 +1165,10 @@ int zynqmp_disp_layer_update(struct
> zynqmp_disp_layer *layer,
>  		unsigned int width;
>  		unsigned int height;
>=20
> -		width =3D drm_format_info_plane_width(info, state->crtc_w, i);
> -		height =3D drm_format_info_plane_height(info, state->crtc_h, i);
> +		width =3D drm_format_info_plane_width(info, drm_rect_width(&state->dst),=
 i);
> +		height =3D drm_format_info_plane_height(info, drm_rect_height(&state->ds=
t), i);
>=20
> -		dma_addr =3D drm_fb_dma_get_gem_addr(state->fb, state, i);
> +		dma_addr =3D drm_fb_dma_get_gem_clipped_addr(state->fb, state, i);
>=20
>  		dma->xt.numf =3D height;
>  		dma->sgl.size =3D drm_format_info_min_pitch(info, i, width);
