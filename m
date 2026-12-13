Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9487A606A6A2
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 10:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7zswmMb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0456510E3EE;
	Sun, 13 Dec 2026 10:14:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DDD5910E3EE
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:13:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AD8B5417FC;
 Sun, 13 Dec 2026 10:13:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D22C1F01562;
 Sun, 13 Dec 2026 10:13:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797156836;
 bh=t7AsIIWJYQkGME0QKN+imC6g8fkOt3f43rXDKl+wy04=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=F7zswmMb0Avyh6fK5+H0TM2hEW3ca0qC/rK6qIrUIMCdOm6tu4U2jdCg2/scvKzpu
 Q3K0u+DbFeTBStYt3T3KbwXaw9udvwUC0+kNinxE+87cAbmef24YwYZL6WRtMFkkT6
 cm1yeAJmyv9jskKDAHCEtmwyvhJvwT7stwlIhmx4zLXEP0bCM2AXAlWteWtK/BYN16
 Esfkl002hLSv982rcpzGxeSqTH7W4W441gjRkP8kS3zd6Wf5KhEXqxKYtsvenXEaeo
 y1ENZ5tOih6lu5sVQu1fQs/F2Af8k3LfJUe2CtxcbT1JzCEgBbJeiJS85aYH0//Mwo
 uSjq7gMpJsAvw==
Message-ID: <sashiko-outbox-266616@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] media: mediatek: vcodec: Add the MT6983 VCP encoder
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261213-aries-vcp-v1-7-29d691be3039@yahoo.com>
References: <20261213-aries-vcp-v1-0-29d691be3039@yahoo.com>
 <20261213-aries-vcp-v1-7-29d691be3039@yahoo.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 10:13:55 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] media: mtk-vcodec: missing system sleep PM callbacks for active
  VCP sessions
- [High] media: mtk-vcodec: unbind UAF from devm lifetime and unclosed
  VCP sessions
- [Medium] media: mtk-vcodec: missing MTK_VCP Kconfig dependencies for
  VCP encoder
- [Medium] media: mediatek: vcodec: unvalidated input_yuv_fmt in
  venc_vcp_set_param()
- [Low] media: mtk-vcodec: missing kernel-doc for dma_dev in
  mtk_vcodec_enc_dev
--

commit ad1f9a78f927af083335631cf33913a4090be8ae
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

media: mediatek: vcodec: Add the MT6983 VCP encoder

This commit adds a VCP-backed H.264 encoder backend for MT6983 to the
MediaTek vcodec encoder driver, using a DMA device provided by the VCP
driver and copying sequence headers into capture buffers on the CPU.

> diff --git a/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_en=
c_drv.c b/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc_drv=
.c
> index 1ddc610e841ff..88cf292af73bb 100644
> --- a/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc_drv.c
> +++ b/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc_drv.c

[ ... ]

> @@ -255,7 +261,24 @@ static int mtk_vcodec_probe(struct platform_device *=
pdev)
> =20
>  	INIT_LIST_HEAD(&dev->ctx_list);
>  	dev->plat_dev =3D pdev;
> +	dev->dma_dev =3D &pdev->dev;
>  	spin_lock_init(&dev->dev_ctx_lock);
> +	dev->venc_pdata =3D of_device_get_match_data(&pdev->dev);
> +	if (pdev->id_entry)
> +		dev->venc_pdata =3D (const void *)pdev->id_entry->driver_data;
> +	if (!dev->venc_pdata)
> +		return -EINVAL;
> +
> +	if (IS_REACHABLE(CONFIG_MTK_VCP) && dev->venc_pdata->uses_vcp) {
> +		dev->dma_dev =3D mtk_vcp_venc_get_dma_dev(pdev->dev.parent);
> +		if (IS_ERR(dev->dma_dev))
> +			return dev_err_probe(&pdev->dev, PTR_ERR(dev->dma_dev),
> +					     "getting the VCP encoder DMA device\n");
> +		ret =3D devm_add_action_or_reset(&pdev->dev, mtk_vcodec_put_dma_dev, d=
ev->dma_dev);
> +		if (ret)
> +			return ret;
> +		goto register_v4l2;
> +	}

[Severity: High]
Can unbinding the encoder or parent VCP device while a /dev/videoN fd is op=
en
cause a use-after-free on dev, dev->dma_dev, and the parent struct mtk_vcp?

Open contexts store dev->dma_dev in src_vq->dev and dst_vq->dev and hold an
active VCP session referencing the parent struct mtk_vcp.  On unbind,
mtk_vcodec_enc_remove() destroys encode_workqueue and m2m_dev_enc without
closing active sessions in dev->ctx_list, and devres then drops dev->dma_dev
and frees dev (and on parent unbind, struct mtk_vcp) before the fd closes.

When userspace later closes the fd, fops_vcodec_release() dereferences the
freed dev and calls venc_vcp_deinit() -> mtk_vcp_venc_close() against the
freed session->vcp.  Shutting down active sessions in mtk_vcodec_enc_remove=
()
and deferring teardown of dev, m2m_dev_enc, encode_workqueue, and
dev->dma_dev to video_device.release (as in mtk-vcp-vdec.c) would avoid thi=
s.

[ ... ]

> @@ -464,6 +489,25 @@ static const struct of_device_id mtk_vcodec_enc_matc=
h[] =3D {
>  };
>  MODULE_DEVICE_TABLE(of, mtk_vcodec_enc_match);
> =20
> +#if IS_REACHABLE(CONFIG_MTK_VCP)
> +static const struct mtk_vcodec_enc_pdata mt6983_vcp_pdata =3D {
> +	.capture_formats =3D mtk_video_formats_capture_h264,
> +	.num_capture_formats =3D ARRAY_SIZE(mtk_video_formats_capture_h264),
> +	.output_formats =3D mtk_video_formats_output,
> +	.num_output_formats =3D ARRAY_SIZE(mtk_video_formats_output),
> +	.min_bitrate =3D 64,
> +	.max_bitrate =3D 40000000,
> +	.core_id =3D VENC_SYS,
> +	.uses_vcp =3D true,
> +};
> +
> +static const struct platform_device_id mtk_vcodec_enc_ids[] =3D {
> +	{ MTK_VCP_VENC_DEVICE_NAME, (kernel_ulong_t)&mt6983_vcp_pdata },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(platform, mtk_vcodec_enc_ids);
> +#endif

[Severity: Medium]
Should drivers/media/platform/mediatek/vcodec/Kconfig also depend on MTK_VC=
P?

VIDEO_MEDIATEK_VCODEC currently depends on VIDEO_MEDIATEK_VPU || MTK_SCP, so
an MT6983-only configuration with CONFIG_MTK_VCP enabled and neither VPU nor
SCP cannot select it.

Without a matching "depends on MTK_VCP || !MTK_VCP", Kconfig also allows
VIDEO_MEDIATEK_VCODEC=3Dy with MTK_VCP=3Dm.  In that build
IS_REACHABLE(CONFIG_MTK_VCP) evaluates to 0 and silently omits
mtk_vcodec_enc_ids and venc_vcp_if, while mtk_vcp_register_venc() still
registers an unbound mtk-vcp-venc device.

[ ... ]

>  static struct platform_driver mtk_vcodec_enc_driver =3D {
>  	.probe	=3D mtk_vcodec_probe,
>  	.remove =3D mtk_vcodec_enc_remove,
> +#if IS_REACHABLE(CONFIG_MTK_VCP)
> +	.id_table =3D mtk_vcodec_enc_ids,
> +#endif
>  	.driver	=3D {
>  		.name	=3D MTK_VCODEC_ENC_NAME,
>  		.of_match_table =3D mtk_vcodec_enc_match,
>  	},
>  };

[Severity: High]
Does mtk_vcodec_enc_driver need system sleep PM callbacks to quiesce m2m jo=
bs
and close active VCP sessions before the parent mtk_vcp_suspend() runs?

v4l2_m2m_schedule_next_job() runs m2mops_venc_device_run() on the
non-freezable system_wq, where it synchronously issues VCP header-encode and
parameter-update requests that can race with parent suspend:

CPU0 (suspend)                    CPU1 (system_wq)
mtk_vcp_suspend()                 m2mops_venc_device_run()
                                    mtk_venc_encode_header()
                                      mtk_vcp_venc_encode_header()
  mtk_vcp_halt_and_reset(vcp)       ...
  clk_bulk_disable_unprepare()        <-- races with active VCP request

Even when idle during suspend, an open VCP session keeps the SMI LARB power=
ed
and vcp->codec_active set.  After resume, mtk_vcp_venc_live() permanently
returns false so operations fail with -EIO while blocking other VCP users
until the fd is closed.  Adding sleep callbacks via pm_sleep_ptr()/pm_ptr()
to call v4l2_m2m_suspend() and close active sessions (like
mtk_vcp_video_suspend() in mtk-vcp-vdec.c) would handle this.

> diff --git a/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_en=
c_drv.h b/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc_drv=
.h
> index 0cddfa13594f5..f2d3e1b1aa506 100644
> --- a/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc_drv.h
> +++ b/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc_drv.h

[ ... ]

> @@ -194,6 +196,7 @@ struct mtk_vcodec_enc_dev {
> =20
>  	struct v4l2_m2m_dev *m2m_dev_enc;
>  	struct platform_device *plat_dev;
> +	struct device *dma_dev;
>  	struct list_head ctx_list;
>  	struct mtk_vcodec_enc_ctx *curr_ctx;

[Severity: Low]
Is @dma_dev missing from the kernel-doc comment for struct
mtk_vcodec_enc_dev?  That triggers a W=3D1 kernel-doc warning.

> diff --git a/drivers/media/platform/mediatek/vcodec/encoder/venc_vcp_if.c=
 b/drivers/media/platform/mediatek/vcodec/encoder/venc_vcp_if.c
> new file mode 100644
> index 0000000000000..d640e5c189313
> --- /dev/null
> +++ b/drivers/media/platform/mediatek/vcodec/encoder/venc_vcp_if.c

[ ... ]

> +static int venc_vcp_set_param(void *handle, enum venc_set_param_type typ=
e,
> +			      struct venc_enc_param *param)
> +{
> +	struct venc_vcp_instance *inst =3D handle;
> +	struct mtk_vcp_venc_settings settings;
> +	u32 value;
> +
> +	switch (type) {
> +	case VENC_SET_PARAM_ENC:
> +		settings =3D (struct mtk_vcp_venc_settings) {
> +			.format =3D param->input_yuv_fmt,

[ ... ]

> +		};
> +		inst->planes =3D (settings.format =3D=3D VENC_YUV_FORMAT_NV12 ||
> +				settings.format =3D=3D VENC_YUV_FORMAT_NV21) ? 2 : 3;
> +		inst->prepend_header =3D false;
> +		return mtk_vcp_venc_setup(inst->session, &settings);

[Severity: Medium]
Can an unvalidated param->input_yuv_fmt of 0 reach VCP firmware and set
inst->planes to 3 for a 1-plane OUTPUT buffer?

vidioc_venc_s_fmt_out() calls mtk_venc_find_format(), which searches
capture_formats before output_formats without checking queue direction.
Userspace can set V4L2_PIX_FMT_H264 (num_planes =3D 1) on the OUTPUT queue,
causing mtk_venc_set_param() to leave param->input_yuv_fmt as 0.

venc_vcp_set_param() then passes format 0 to mtk_vcp_venc_setup() and
defaults inst->planes to 3, so venc_vcp_encode() submits zeroed dma_addr and
size entries for planes 1 and 2, risking IOMMU faults or a VCP
halt-and-reset.  Validating input_yuv_fmt with a switch in
venc_vcp_set_param() (returning -EINVAL otherwise) and filtering formats by
queue direction would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-vcp-=
v1-0-29d691be3039@yahoo.com?part=3D7
