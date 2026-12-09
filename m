Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA3F606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=guyRWGlb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B528610EC05;
	Wed,  9 Dec 2026 15:51:56 +0000 (UTC)
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com
 [209.85.219.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E8C110EA5F
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 00:05:20 +0000 (UTC)
Received: by mail-qv1-f53.google.com with SMTP id
 6a1803df08f44-9213eb1f3a7so3938896d6.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 16:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796774719; x=1797379519; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vS/m9M647Is7luwGhnwlw7zQ6npPV7t4lD9jA3cyqPw=;
 b=guyRWGlbbzy6DxcI5jzEmw2EsnV/Ij3uffmqOymraHtfb5kBgx81rlpaWZHI8E0iYf
 LiaxxDmCgJ/CWi7cDe0s9kPaSXltp86+kLa8y/vo/pmj/kk/afM5IofXI7bzfEgSGcp5
 oPASSOSu/OUQ7leGn7f8qAjRp/9li/JVYPBUoX4mpOt05Z8J72GPk00Q5h/6GP3E7DzG
 Qsy9s9FWbsrTFKBEFE0tNlDWl02wdmT8KP2PKwmAJSqobJYux4XKYZuwnx4juuFx2MJW
 ZwcNdRmWRW26mM5L/phEJp5phnSllXlrpInIqYs3FbkKfF8+iZIfYzGvF4MfODqh0Ebt
 apHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796774719; x=1797379519;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vS/m9M647Is7luwGhnwlw7zQ6npPV7t4lD9jA3cyqPw=;
 b=KjahnlpJYkm+4IX9XtOY/DrvbRIjEM0B0hxqNGwMzmxAYlVS8nN/Aj5Ics874CMZ7T
 9CfnDcLYFMD16Vrb7ah2G5jAHWRcORRviNdpv9bdnEE8tRnW1Ilcw4UUtczSPWHXucbD
 MTjy2MH1CDquor1G6sXJ7EwCo9Jp4Rq0E7419IvT9OK3MJ1B5l16PvXQxgOfVzLmR9GH
 txk2VVOhcXeIZLd91tqU2lc6Yjmmvmjs5F0HizApsVeBAUmdFTZlpWpBJtnbKwZRpDf2
 PoGC5sVMiV6CKJR8q21bWSHTJbh60hOwGclGAjaYAXaOZCdgKmNLJRb+qhReR42c2wqm
 dgQg==
X-Forwarded-Encrypted: i=1;
 AL+hErHUdHFX6EbMX9Y4OLkH3i8D8QMnNR3sfkrU1g8D5UugykAfTU/E15kBMTuT0mivMPeRw+7FBQrm168=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z91650z2tWkXbJTvvbx+Pz9LDKe9+b0bFvZi5wsTNal7zszH+RE
 Yu23WJ8tcX3BJEi1v11qKwNaQu69ePoOZc+brW19mwyWczwdQmryVb3O
X-Gm-Gg: AZFdTZeDPJ/fGBwkzr3PK1TBaQiFjLWK9UWWBsPaEFJ0Mdo+oZ8zJE3/lPj8gaJUaeo
 YCTINmAoGVpDVc0HWsscCbXmbFDw+7zAeo8bYaISOt7J82ycw0Ujk7nzckKoGHQ3yZ7itPY7pYN
 xTAwS34UhaMnfzWDJ5NIx0LBpTBir/GcxXG0q0Zc3qPHq2qfaPEOxxFJdlhcUa95D5ySzgNUF1L
 6lvmMdwpc8/JRB8mF5w0e4/YmejGI+C71HuhoY/MxQRmqSwOzb/SbuwFBmi+4BaTbsjbILqDJS7
 RNfwSTJ63ly+a/WC6vVY+iqsim1AOxAMAKuNcY+WG7SDNibRWk7XWR23qT/F0A1RXxDxW3IyuYc
 P6p3YeWB7Ds/m+eRspVP38scRscGrCXwhN+k178DEyF0IW4ItCkePvJd0xkuqyYwYE8U+LV6KvJ
 Irst3+H4KBfiv3JGf//pDsFUjvto7EqAIUDCiUheFrLNmdSRvbm067qJ6yDZ5KmcfPbkjaz8F69
 ynD5dG2HjaB2emF3ybUN0SfGG+bTkDhf/AaIccoH0nNLZLhbbpK7PrpU25sL3jW50EWYqQBujId
 AA4ECKJRj94fFTWnXa8l8WTBL/9lVWyMD5UDMeKPR9gysMbBKKaWWY6+jJMQx2Ab1a1E9PzW8Ud
 xNv1A4+iekLg3+9rGQDWiUTeM8/H+vs5dCP+7Pk5jrRHCSHHSzms=
X-Received: by 2002:a05:620a:2b96:b0:949:7b15:95c9 with SMTP id
 af79cd13be357-94ac2f4276emr190193985a.39.1796774718982; 
 Tue, 08 Dec 2026 16:05:18 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ac43f90cbsm45521085a.15.2026.12.08.16.05.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 16:05:18 -0800 (PST)
Message-ID: <1890c707-ff83-417f-ae56-a94f5dfdb321@gmail.com>
Date: Tue, 8 Dec 2026 19:05:17 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 02/13] drm/mediatek: Implement Display Stream
 Compression support
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 chunkuang.hu@kernel.org
Cc: p.zabel@pengutronix.de, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 matthias.bgg@gmail.com, jitao.shi@mediatek.com,
 dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, kernel@collabora.com,
 justin.yeh@mediatek.com, jason-jh.lin@mediatek.com
References: <20260916110825.102631-1-angelogioacchino.delregno@collabora.com>
 <20260916110825.102631-3-angelogioacchino.delregno@collabora.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20260916110825.102631-3-angelogioacchino.delregno@collabora.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Wed, 09 Dec 2026 15:51:55 +0000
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 9/16/26 7:08 AM, AngeloGioacchino Del Regno wrote:
[...]
> For the time being, even though the latest MediaTek SoCs do
> support DSC v1.2, only DSC v1.1 pre-scr support is implemented
> as an initial contribution (which is rather big, and 1.2 would
> make it even bigger - but that can anyway be implemented later).
> 

[...]

> +static int mtk_dsi_set_dsc_params(struct mtk_dsi *dsi)
> +{
> +	struct drm_dsc_config *dsc = dsi->dsc;
> +	struct device *dev = dsi->host.dev;
> +	int ret;
> +
> +	if (dsc->bits_per_pixel & GENMASK(3, 0)) {
> +		dev_err(dev, "Fractional bits_per_pixel not supported\n");
> +		return -EINVAL;
> +	}
> +
> +	if (dsc->bits_per_component != 8) {
> +		dev_err(dev, "%u bits per component is not supported\n",
> +			dsc->bits_per_component);
> +		return -EINVAL;
> +	}
> +
> +	dsc->simple_422 = false;
> +	dsc->convert_rgb = true;
> +	dsc->vbr_enable = false;
> +
> +	drm_dsc_set_const_params(dsc);
> +	drm_dsc_set_rc_buf_thresh(dsc);
> +
> +	ret = drm_dsc_setup_rc_params(dsc, DRM_DSC_1_2_444);
> +	if (ret) {
> +		dev_err(dev, "Cannot find DSC RC params\n");
> +		return ret;
> +	}
> +
> +	dsc->initial_scale_value = drm_dsc_initial_scale_value(dsc);
> +	dsc->line_buf_depth = dsc->bits_per_component + 1;
> +
> +	return drm_dsc_compute_rc_parameters(dsc);
> +}[...]

Hi Angelo,

I ran into a related issue on my MT6835 tablet with BOE/HX83102J panel.
mtk_dsi_set_dsc_params() right now always overwrites dsi->dsc even
when the panel driver already populated its own RC parameters.

The panel on this tablet hardcodes its own PPS/RC table instead of
taking a standard PPS packet from the host. Its expected table matches
DRM_DSC_1_1_PRE_SCR (except range 14 max_qp = 13) so neither the 1_1 or
1_2 helper tables match the hardware.

Would it be possible to skip the drm_dsc_set_const_params() / 
drm_dsc_setup_rc_params() / drm_dsc_compute_rc_parameters() block when
the panel already supplied them, e.g. if (dsc->rc_model_size) return 0?

Perhaps that could keep the current behavior intact for panels that
only fill in basic geometry while allowing panels with fixed/custom RC
tables to use their own without clobbering the SoC encoder side.

Thanks,
Haipeng
