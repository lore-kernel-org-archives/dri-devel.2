Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43361606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:16:31 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B77510E63D;
	Mon, 28 Dec 2026 14:16:30 +0000 (UTC)
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F54210E63D
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:16:29 +0000 (UTC)
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.102.30])
 by APP-03 (Coremail) with SMTP id rQCowAAnsl0xbzJr+RMYAQ--.2344S2;
 Mon, 28 Dec 2026 22:16:18 +0800 (CST)
Message-ID: <a2ec23290ed55993a0c3c511235ea2fdbb7c8337.camel@iscas.ac.cn>
Subject: Re: [PATCH v2] drm/verisilicon: use ERR_CAST instead of
 ERR_PTR(PTR_ERR())
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: Aryan Sinha <sinha.aryan03@gmail.com>, dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard	
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Date: Mon, 28 Dec 2026 22:16:17 +0800
In-Reply-To: <20261226172214.4629-1-sinha.aryan03@gmail.com>
References: <20261226172214.4629-1-sinha.aryan03@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: rQCowAAnsl0xbzJr+RMYAQ--.2344S2
X-Coremail-Antispam: 1UD129KBjvJXoW7WrW8WF4UAryrKFW8Cr17ZFb_yoW8Zry3pF
 42kFWjyFyFvw42qrZrCa1Dta43ZasrK39agr43JwsYvr1ktF1DWFn5Cry5Jas8ZFW7GrWf
 tF4vkF1YkrW2vF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUkYb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
 A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
 jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
 A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
 w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMc
 vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCF04k2
 0xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI
 8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41l
 IxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIx
 AIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2
 jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU89Z23UUUUU==
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E5=9C=A8 2026-12-26=E5=85=AD=E7=9A=84 22:52 +0530=EF=BC=8CAryan Sinha=E5=
=86=99=E9=81=93=EF=BC=9A
> ERR_CAST says the same thing without the round trip through an error
> code.
>=20
> Reviewed-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
> ---
>=20
> Notes:
>     v2:
>       - v1 was not applying on latest tree, so rebased on next-20261221.
>         There is no change in the code.
>       - added Reviewed-by of Icenowy, thanks for that

Ah I was always feeling that I have applied it, it seems that this is my
human hallucination...

Anyway, sorry for this. I would apply this patch in this week.

Thanks,
Icenowy

>     v1: https://lore.kernel.org/all/20261001163104.51165-1-sinha.aryan03@=
gmail.com/
>=20
>  drivers/gpu/drm/verisilicon/vs_bridge.c | 2 +-
>  drivers/gpu/drm/verisilicon/vs_crtc.c   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/verisilicon/vs_bridge.c b/drivers/gpu/drm/ve=
risilicon/vs_bridge.c
> index 503a4b3da..9a6df5ad6 100644
> --- a/drivers/gpu/drm/verisilicon/vs_bridge.c
> +++ b/drivers/gpu/drm/verisilicon/vs_bridge.c
> @@ -327,7 +327,7 @@ struct vs_bridge *vs_bridge_init(struct drm_device *d=
rm_dev,
>  =09=09=09=09       bridge_funcs);
>  =09if (IS_ERR(bridge)) {
>  =09=09drm_bridge_put(next);
> -=09=09return ERR_PTR(PTR_ERR(bridge));
> +=09=09return ERR_CAST(bridge);
>  =09}
> =20
>  =09bridge->crtc =3D crtc;
> diff --git a/drivers/gpu/drm/verisilicon/vs_crtc.c b/drivers/gpu/drm/veri=
silicon/vs_crtc.c
> index c24c1588c..3220fd774 100644
> --- a/drivers/gpu/drm/verisilicon/vs_crtc.c
> +++ b/drivers/gpu/drm/verisilicon/vs_crtc.c
> @@ -172,7 +172,7 @@ struct vs_crtc *vs_crtc_init(struct drm_device *drm_d=
ev, struct vs_dc *dc,
>  =09primary =3D vs_primary_plane_init(drm_dev, dc);
>  =09if (IS_ERR(primary)) {
>  =09=09drm_err(drm_dev, "Couldn't create the primary plane\n");
> -=09=09return ERR_PTR(PTR_ERR(primary));
> +=09=09return ERR_CAST(primary);
>  =09}
> =20
>  =09/* Create our cursor plane */

