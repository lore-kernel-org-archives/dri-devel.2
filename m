Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C74C606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 16:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=o7UxC2yH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 609AA10E065;
	Sat,  2 Jan 2027 16:12:30 +0000 (UTC)
Received: from mail-244102.protonmail.ch (mail-244102.protonmail.ch
 [109.224.244.102])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B896110E065
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 16:12:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1798906336; x=1799165536;
 bh=g+17Bd61sd79AHUgCWPpEMLq6pyVMWszufaExhij6XE=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=o7UxC2yHwytTfbxqo0adXkTlwCqvA7d8jWMYOJoggjAGjyMua9ycG+5RG1k+atEh+
 GZF7K9fwbppMnrORtjzYcLmPZWcysFJuKe9CandISrym2dfLjIK8SUZ1Lk8gcE6SpY
 +Yw4x9e5x9lwFW9V3cpHJZjOMqjSFsK5iCIOtSuOSaiBQGs8d1w6328PuIMd7eYil0
 qrUQjo8SRaUnPV3bbUlxU1nAuPt0Ga4qFuQTCxFGu8zM6/hU9audONc+DMllOB07wp
 Jg8V1gloGHnlNVkwIdzA5scpsc1v+6zgDmK+YVP2vn6teEEti2Yfag7mcxRnIN3+zA
 sukncN/67PobA==
Date: Sat, 02 Jan 2027 16:12:14 +0000
To: alx.linux.dev@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 2/2] drm/mediatek: rdma: configure direct-link ultra
 thresholds on MT8173
Message-ID: <LK4w8om2md-4NkrUy9stD0QN7A2GswuQlIZ-g_9qqazMTamulMxTnVlyeAvP8wtqTQC2OzyofqAEZsb06NiIe-Ts6crAgTIhZTVm_Uv5Px8=@protonmail.com>
In-Reply-To: <20270102-mt8173-disp-qos-v1-2-7e7a764fc3d4@gmail.com>
References: <20270102-mt8173-disp-qos-v1-0-7e7a764fc3d4@gmail.com>
 <20270102-mt8173-disp-qos-v1-2-7e7a764fc3d4@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 3e203fdf422307f79fe85e7f9c0f8ded3b3b24f8
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Saturday, January 2nd, 2027 at 2:33 AM, Alex Novak via B4 Relay <devnull=
+alx.linux.dev.gmail.com@kernel.org> wrote:

...

> +static u32 mtk_rdma_config_direct_link_ultra(struct mtk_disp_rdma *rdma,
> +=09=09=09=09=09     struct cmdq_pkt *cmdq_pkt,
> +=09=09=09=09=09     unsigned int width,
> +=09=09=09=09=09     unsigned int height,
> +=09=09=09=09=09     unsigned int vrefresh,
> +=09=09=09=09=09     unsigned int fifo_size)
> +{
> +=09/* Worst-case XRGB8888 (4 Bpp) in direct-link mode. */
> +=09unsigned int fps =3D vrefresh ? vrefresh : 60;
> +=09u32 fifo_slots =3D fifo_size / 16;
> +=09u64 consume =3D div_u64((u64)width * height * fps * 4 * 115, 16 * 100=
);

Magic values. Put a comment or #define, not just mention in the commit
message.

> +=09u32 ultra_low =3D div_u64(consume * 6, 1000000);
> +=09u32 pre_ultra_low =3D div_u64(consume * 8, 1000000);
> +=09u32 pre_ultra_high =3D div_u64(consume * 9, 1000000);

Same for 6, 8 and 9. USEC_PER_SEC for 1000000.

Also, this doesn't match downstream values for 4, 6 and 7 us from
mt8173 kernel [1]. Where do 6, 8 and 9 come from?

> +=09u32 pre_ultra_low_ofs, pre_ultra_high_ofs, gmc;
> +
> +=09ultra_low =3D clamp_t(u32, ultra_low, 1, 0xff);
> +=09pre_ultra_low =3D min_t(u32, pre_ultra_low, fifo_slots - 1);
> +=09pre_ultra_high =3D min_t(u32, pre_ultra_high, fifo_slots - 1);
> +=09pre_ultra_low_ofs =3D pre_ultra_low > ultra_low ?
> +=09=09=09    min_t(u32, pre_ultra_low - ultra_low, 0xff) : 1;
> +=09pre_ultra_high_ofs =3D pre_ultra_high > pre_ultra_low ?
> +=09=09=09     min_t(u32, pre_ultra_high - pre_ultra_low, 0xff) : 1;
> +
> +=09gmc =3D FIELD_PREP(RDMA_ULTRA_THRESHOLD_LOW, ultra_low) |
> +=09      FIELD_PREP(RDMA_PRE_ULTRA_THRESHOLD_LOW_OFS, pre_ultra_low_ofs)=
 |
> +=09      FIELD_PREP(RDMA_ULTRA_THRESHOLD_HIGH_OFS, 1) |
> +=09      FIELD_PREP(RDMA_PRE_ULTRA_THRESHOLD_HIGH_OFS, pre_ultra_high_of=
s);
> +=09mtk_ddp_write(cmdq_pkt, gmc, &rdma->cmdq_reg, rdma->regs,
> +=09=09      DISP_RDMA_MEM_GMC_SETTING_0);
> +
> +=09return min_t(u32, ultra_low + pre_ultra_low_ofs, fifo_slots - 1) * 16=
;
> +}
> +
>  void mtk_rdma_config(struct device *dev, unsigned int width,
>  =09=09     unsigned int height, unsigned int vrefresh,
>  =09=09     unsigned int bpc, struct cmdq_pkt *cmdq_pkt)
> @@ -207,6 +248,11 @@ void mtk_rdma_config(struct device *dev, unsigned in=
t width,
>  =09 * threhold will not overflow
>  =09 */
>  =09threshold =3D rdma_fifo_size * 7 / 10;
> +=09if (rdma->data->set_direct_link_ultra)
> +=09=09threshold =3D mtk_rdma_config_direct_link_ultra(rdma, cmdq_pkt,
> +=09=09=09=09=09=09=09      width, height,
> +=09=09=09=09=09=09=09      vrefresh,
> +=09=09=09=09=09=09=09      rdma_fifo_size);

Does this override threshold for all mt8173 (and so mt6795) boards?
For example, Chromebooks will drop from 70% to 28% for no reason.

[1] https://github.com/mt8173-dev/android_kernel_amazon_sloane/blob/7cdf75e=
7ac0ba7009ff98fe71b291b118f634e77/drivers/misc/mediatek/dispsys/mt8173/ddp_=
rdma.c#L354

Best regards,
Roman
