Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9BC5606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 02:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTtBWAsw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02F3510E41E;
	Tue, 15 Dec 2026 02:39:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E357910E008
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:38:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 069276132B;
 Tue, 15 Dec 2026 02:38:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04C4E1F01564;
 Tue, 15 Dec 2026 02:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797302335;
 bh=ogcRCtC/EkKM1e5Yh2mzeC7RqK0crycGgjcwPTyFlCQ=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=RTtBWAsw1aWzXdZqOxW3B46srz0mZVpP87TfL1zFcRrKqI7bF7fNNIkNIUG0UZpUu
 9ZIg3FXkQvXJCmw7qCYaS5PM+2jSphlWXJOnML4AM0CdMKnNG66+aoXoZlZoNl2Qo3
 NilOERrsMAP5qWX3HtAJsQ67xmXM7x7zX1KDfRlT/Eu76MfT10bqHgNM7aPN2Vftxf
 vddpJAXcioT5Kjg4tCmkJ6HKBiMWKSsgUJ792WYVolKbr5S53mHvepWNb7MPgj32h2
 aYRrmrM/8u3hPbY+maxkt0+xjvQCSIj8PSvfTE2BB4swhPgT7VckNy3i9FLtE4Iuus
 BC6L0DdraJtBQ==
Message-ID: <a6e5eefc-478c-4524-95b5-6d07bcebf9a5@kernel.org>
Date: Tue, 15 Dec 2026 03:38:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/7] soc: mediatek: Add the MT6983 VCP driver
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Sumit Semwal <sumits@kernel.org>, =?UTF-8?Q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>,
 Tiffany Lin <tiffany.lin@mediatek.com>,
 Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
 Yunfei Dong <yunfei.dong@mediatek.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, dri-devel@lists.freedesktop.org,
 linaro-mm-sig@lists.linaro.org, phone-devel@vger.kernel.org
References: <20261213-aries-vcp-v1-0-29d691be3039@yahoo.com>
 <20261213-aries-vcp-v1-5-29d691be3039@yahoo.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <20261213-aries-vcp-v1-5-29d691be3039@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 13/12/2026 09:35, Venkat Yadlapati wrote:
> Add a driver for the Video Companion Processor of the MT6983 (Dimensity
> 9000). The firmware is started through the secure monitor, and the
> driver provides its video decoder and encoder IPI services, over the VCP
> mailboxes and shared memory, to the V4L2 drivers. It also powers the
> decoder and encoder engines, and handles their interrupts for the
> firmware.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  MAINTAINERS                              |    8 +
>  drivers/soc/mediatek/Kconfig             |   10 +
>  drivers/soc/mediatek/Makefile            |    1 +
>  drivers/soc/mediatek/mtk-vcp.c           | 2862 ++++++++++++++++++++++++++++++
>  include/linux/soc/mediatek/mtk-vcp.h     |  120 ++
>  include/linux/soc/mediatek/mtk_sip_svc.h |    4 +
>  6 files changed, 3005 insertions(+)

You stuck SoC patches in the middle of media patches. Don't. Why would
media driver (patch 6 and 7) depend on this? It cannot, as soc goes
different tree. If answer is in soc header, then this does not look
right. Why media code needs some interfaces from soc? Soc should not
expose interfaces to other systems, except some standard SoC-related
comunication channel, like MMIO access wrappers. Nothing in commit msg
explains that. Actually, commit msg CLEARLY says mailboxes which
obviously are not in the drivers/soc/!

Do not mix independent subsystems.

This CANNOT be merged via media tree.

> +static struct platform_driver * const mtk_vcp_drivers[] = {
> +	&mtk_vcp_vdec_engine_driver,
> +	&mtk_vcp_venc_engine_driver,
> +	&mtk_vcp_driver,
> +};
> +
> +static int __init mtk_vcp_init(void)
> +{
> +	return platform_register_drivers(mtk_vcp_drivers, ARRAY_SIZE(mtk_vcp_drivers));
> +}
> +module_init(mtk_vcp_init);
> +
> +static void __exit mtk_vcp_exit(void)
> +{
> +	platform_unregister_drivers(mtk_vcp_drivers, ARRAY_SIZE(mtk_vcp_drivers));
> +}
> +module_exit(mtk_vcp_exit);

Please do not come with own way of registering drivers. Why would a SoC
driver register some other drivers instead of their own initcalls?

> +
> +MODULE_DESCRIPTION("MediaTek MT6983 Video Control Processor");
> +MODULE_LICENSE("GPL");
> +MODULE_IMPORT_NS("DMA_BUF");
> diff --git a/include/linux/soc/mediatek/mtk-vcp.h b/include/linux/soc/mediatek/mtk-vcp.h
> new file mode 100644
> index 000000000000..5ec58be968f5
> --- /dev/null
> +++ b/include/linux/soc/mediatek/mtk-vcp.h
> @@ -0,0 +1,120 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +#ifndef __LINUX_SOC_MEDIATEK_MTK_VCP_H
> +#define __LINUX_SOC_MEDIATEK_MTK_VCP_H
> +
> +#include <linux/bits.h>
> +#include <linux/types.h>
> +#include <linux/videodev2.h>
> +
> +struct device;
> +struct dma_buf;
> +struct mtk_vcp_vdec_session;
> +struct mtk_vcp_venc_session;
> +
> +#define MTK_VCP_VDEC_DEVICE_NAME	"mtk-vcp-vdec"
> +#define MTK_VCP_VENC_DEVICE_NAME	"mtk-vcp-venc"
> +#define MTK_VCP_VDEC_MAX_BUFFERS	32
> +
> +#define MTK_VCP_VDEC_RES_CHANGE		BIT(0)
> +#define MTK_VCP_VDEC_NEED_HEADER	BIT(3)
> +#define MTK_VCP_VDEC_NEED_BUFFER	BIT(4)
> +#define MTK_VCP_VDEC_CROP_CHANGE	BIT(5)
> +#define MTK_VCP_VDEC_NO_OUTPUT		BIT(6)
> +
> +struct mtk_vcp_vdec_picture {
> +	u32 width;
> +	u32 height;
> +	u32 stride;
> +	u32 buffer_height;
> +	u32 size;
> +	u32 min_buffers;
> +	struct v4l2_rect crop;
> +	u32 colorspace;
> +	u32 ycbcr_enc;
> +	u32 xfer_func;
> +	u32 quantization;
> +};
> +
> +struct mtk_vcp_vdec_packet_info {
> +	dma_addr_t dma;
> +	u32 length;
> +	u32 capacity;
> +	u32 flags;
> +	u32 queued_frames;
> +	u32 index;
> +	u64 token;
> +	u64 timestamp;
> +	bool header;
> +};
> +
> +struct mtk_vcp_vdec_result {
> +	u32 changes;
> +	u32 error_map;
> +	bool latency_started;
> +};
> +
> +enum mtk_vcp_vdec_event_type {
> +	MTK_VCP_VDEC_STREAM_FREE,
> +	MTK_VCP_VDEC_FRAME_DISPLAY,
> +	MTK_VCP_VDEC_FRAME_FREE,
> +};
> +
> +struct mtk_vcp_vdec_ops {
> +	void (*wake)(void *data);
> +	void (*picture_done)(void *data);
> +	struct dma_buf *(*pin_buffer)(void *data, bool capture, u32 index);
> +	void (*buffer)(void *data, enum mtk_vcp_vdec_event_type type,
> +		       u64 token, u64 timestamp, u32 flags);
> +};
> +
> +/* The caller serializes all session operations. The wake callback runs in IRQ context. */
> +struct mtk_vcp_vdec_session *
> +mtk_vcp_vdec_open(struct device *dev, u32 fourcc,
> +		  const struct mtk_vcp_vdec_ops *ops, void *data);
> +void mtk_vcp_vdec_close(struct mtk_vcp_vdec_session *session);
> +int mtk_vcp_vdec_process(struct mtk_vcp_vdec_session *session);
> +int mtk_vcp_vdec_configure(struct mtk_vcp_vdec_session *session, u32 width, u32 height);
> +int mtk_vcp_vdec_frame_count(struct mtk_vcp_vdec_session *session, u32 count);
> +int mtk_vcp_vdec_push_stream(struct mtk_vcp_vdec_session *session,
> +			     const struct mtk_vcp_vdec_packet_info *packet,
> +			     struct mtk_vcp_vdec_result *result);
> +int mtk_vcp_vdec_picture(struct mtk_vcp_vdec_session *session,
> +			 struct mtk_vcp_vdec_picture *picture);
> +void mtk_vcp_vdec_color(struct mtk_vcp_vdec_picture *picture, u32 primaries,
> +			u32 transfer, u32 matrix, bool full_range);
> +int mtk_vcp_vdec_push_frame(struct mtk_vcp_vdec_session *session,
> +			    dma_addr_t dma, u64 token, u32 index);
> +int mtk_vcp_vdec_flush(struct mtk_vcp_vdec_session *session, bool drain);
> +struct device *mtk_vcp_vdec_get_core(struct device *dev);
> +
> +struct mtk_vcp_venc_settings {
> +	u32 format;
> +	u32 width;
> +	u32 height;
> +	u32 buffer_width;
> +	u32 buffer_height;
> +	u32 bitrate;
> +	u32 framerate;
> +	u32 gop_size;
> +	u32 intra_period;
> +	u32 profile;
> +	u32 level;
> +};
> +
> +struct device *mtk_vcp_venc_get_dma_dev(struct device *dev);
> +struct mtk_vcp_venc_session *mtk_vcp_venc_open(struct device *dev);
> +void mtk_vcp_venc_close(struct mtk_vcp_venc_session *session);
> +int mtk_vcp_venc_setup(struct mtk_vcp_venc_session *session,
> +		       const struct mtk_vcp_venc_settings *settings);
> +int mtk_vcp_venc_update(struct mtk_vcp_venc_session *session, u32 id, u32 value,
> +			bool has_value);
> +int mtk_vcp_venc_encode(struct mtk_vcp_venc_session *session, const dma_addr_t *input,
> +			const u32 *sizes, unsigned int planes, dma_addr_t output,
> +			u32 capacity, u32 *bytes, bool *keyframe);
> +/* The caller serializes session operations. The header is valid until the
> + * next header command, session reset or close.
> + */
> +int mtk_vcp_venc_encode_header(struct mtk_vcp_venc_session *session, const void **header,
> +			       u32 *bytes);
> +
> +#endif
> diff --git a/include/linux/soc/mediatek/mtk_sip_svc.h b/include/linux/soc/mediatek/mtk_sip_svc.h
> index 6c95a29b79fa..73f071b1a028 100644
> --- a/include/linux/soc/mediatek/mtk_sip_svc.h
> +++ b/include/linux/soc/mediatek/mtk_sip_svc.h
> @@ -31,4 +31,8 @@
>  /* IOMMU related SMC call */
>  #define MTK_SIP_KERNEL_IOMMU_CONTROL	MTK_SIP_SMC_CMD(0x514)
>  
> +/* Video Control Processor */
> +#define MTK_SIP_TINYSYS_VCP_CONTROL	MTK_SIP_SMC_CMD(0x52c)
> +#define MTK_SIP_KERNEL_DAPC_MMUP_CONTROL	MTK_SIP_SMC_CMD(0x52e)
> +
>  #endif
> 


Best regards,
Krzysztof
