Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB6E606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qb/2anGm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 11D1B10E874;
	Wed,  9 Dec 2026 15:51:57 +0000 (UTC)
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com
 [209.85.160.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B42B10E0F1
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 23:56:05 +0000 (UTC)
Received: by mail-qt1-f175.google.com with SMTP id
 d75a77b69052e-55b8cd4e2abso2814921cf.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 15:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796774164; x=1797378964; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=dqN3o3sI7BOI0iRwvDV9ylD5xarulR8pLjoGNTNrVyk=;
 b=Qb/2anGmfa2XMN6pQ1yOzTuJ7c+v9SiMJ0rHrtB2d4Pv8RRIy1AtUK7mJz7Amnuayd
 nUlTqEVQ1ipyS5QUa9MXXRODqZ+32twhTDcW3RlRljwLB37u0eqNLYoczZn5Rhe79kku
 2GjIgqBXcM1ba9AVtdm3eBZXT5+0nfdBrCJaStr6WrwVv1voMCQypSWdVqRc316ZJuR7
 qHG9N+Ib1If75Lpk8WT1ZfQPiycd3HZXaxJH1ZzfPINgQHCQCwk440bfPzMueNg4B8Lg
 hfvoUBWH04k9EQDcJc7Ov0FkanyFrek1XzsG5iBIGLq/0/YsHnDz1Ksl65EDSojVBeFy
 UR5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796774164; x=1797378964;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dqN3o3sI7BOI0iRwvDV9ylD5xarulR8pLjoGNTNrVyk=;
 b=MXibd5NWOgxsINKF2F5lEOZZA0YHhE61BBtroKkjYr9OViDFAib4+itbRhL95ZlwGk
 ufeH0hizY/mZ6Ik/zOYkDu4bacdKS4Rx7PmLUxhcNuGR3n9DV/G9WEOngKrmcUj3RDFM
 9d7IdsOq4HgsE6Uxc/QeIkcpgC+6Ot4U45Q/O7vkzCFQ3UvkeTDHfiOj/subZJsglWVC
 IQWkYuJhpyEIaY9u5QtaqfiSf2W33I5TEXvbaF9iD2gJy+gb/GmgCEscY+TQfEOnF+B2
 JX0oAQuIlz3aOZsvDsslT4hBUQlQFpSwFRzq/5dJt585f11v+aVeklAMkecceqjazNrp
 NcJg==
X-Forwarded-Encrypted: i=1;
 AL+hErFYy5IYMvOBH9YzIS4aPsON8WAhNbzQetfDNukuG20O3DsoSwOITPr9oTJhHrv2tDmG+TvFSdtGMvk=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/9wNX+x9mqLpWK6z3wyZG91RpkP/ybPTp+jZvzVUDva9dgOfnw
 iHd//v0c2XTEvtA2yzVI4vkoMg8am+VL7gJWjtCIU4+pgItzs3XEX1Bd
X-Gm-Gg: AZFdTZeLiGyD03zNVa/5gD1PA6pou6dIkXG+1JGQ883cc+3j5p3WIDfUKBgoI1MJ0ZK
 Exc2alQJhUI19kG9tq9Iu9ohm1CAhygi2ZRBWV3SrVyDK060bzKgzAgyKGN9/vr9JgwKCLYhcyf
 Gsz4DC2SUgLWXtIITZkJcxiHbxV5iULjGlOSRGVmygQFAncM+2n2x62JnZ+2yfrGzYNi7dZfwtx
 qPoa7yR1mrLvuhp333wsUiH7iiTZNwr6kTXH9nRxQRxPDouZg5wlgbjBbg0LVPAUCtvHqgctoED
 GZH0pfT+9XJ7pbx8c4ejC+AErWV45G8urcm0CO4xAFbvIlYzUHT2U05jvDormMw2ymXEpoC7d5r
 7Yy6IKClY1ZUF2RDepKVQUCNqESZqRsPkxhbuBUouuRDay8e/F+F8IyyBZslC+cRnsyt9LDujBQ
 lVUxL2dYGbciVM3vNMYMmjRjWGx4rWHr+9fUTd4OqB70//M91GfOSf8AwRTtH+CVtnpMJaj0t81
 CzkezmTQw9h3otpqx/5OfSQVkoofDTfGGt9hyXiUnrcm/3P7a7NvtFmtmlLovVpfUAfFOJckzpV
 oCBNBG16P5vDRQuA+Jnmkr2r6BsHl9D3jepbHx0flczrwWBtm/RHbjvj8Ut7IAxiCIFrxBkSNog
 GIgUOKgEMfwgKVt9p6M4Jq1hioZtlX0m7mKJOKRGJDswrQIoonhA=
X-Received: by 2002:a05:622a:14c6:b0:536:92a8:aa99 with SMTP id
 d75a77b69052e-55e7da6b184mr10751421cf.71.1796774164179; 
 Tue, 08 Dec 2026 15:56:04 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3157656sm5932586d6.24.2026.12.08.15.56.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 15:56:03 -0800 (PST)
Message-ID: <7c8bb877-a0db-4d7f-a5cf-14dc1dbaeb67@gmail.com>
Date: Tue, 8 Dec 2026 18:56:02 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 02/13] drm/mediatek: Implement Display Stream
 Compression support
To: sashiko-reviews@lists.linux.dev,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: robh@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org
References: <20260916110825.102631-1-angelogioacchino.delregno@collabora.com>
 <20260916110825.102631-3-angelogioacchino.delregno@collabora.com>
 <20260916112209.15D5A1F00893@smtp.kernel.org>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20260916112209.15D5A1F00893@smtp.kernel.org>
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

On 9/16/26 7:22 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential issue(s) to consider:
> - [High] drm/mediatek: dsc: Hardware enabled before configuration causing mid-flight reconfiguration
> - [High] drm/mediatek: dsc: Stale dsc_config_done flag breaks non-DSC display modes
> - [Medium] drm/mediatek: mtk_dsi: Uninitialized DSC slice_chunk_size used in early PS control write
> --
> 
> commit 28d40a7882b85945a98abc9cb60efffdd694dc30
> Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
> 
> drm/mediatek: Implement Display Stream Compression support
> 
> This commit introduces a new driver for the Display Stream Compression (DSC)
> IP and adds DSC parameter handling to the mtk_dsi driver to compute and
> configure the required compression parameters.
> 
>> diff --git a/drivers/gpu/drm/mediatek/mtk_crtc.c b/drivers/gpu/drm/mediatek/mtk_crtc.c
>> --- a/drivers/gpu/drm/mediatek/mtk_crtc.c
>> +++ b/drivers/gpu/drm/mediatek/mtk_crtc.c
> [ ... ]
>> @@ -406,6 +409,17 @@ static int mtk_crtc_ddp_hw_init(struct mtk_crtc *mtk_crtc)
>>  	for (i = 0; i < mtk_crtc->ddp_comp_nr; i++) {
>>  		struct mtk_ddp_comp *comp = mtk_crtc->ddp_comp[i];
> [ ... ]
>>  		mtk_ddp_comp_config(comp, width, height, vrefresh, bpc, NULL);
>>  		mtk_ddp_comp_start(comp);
>>  	}
>>  
>> +	/* Setup the DSC if present, with the config coming from DSI */
>> +	if (comp_dsc && comp_dsi) {
>> +		dsc_cfg = mtk_dsi_get_dsc_config(comp_dsi->dev);
>> +		if (dsc_cfg)
>> +			mtk_ddp_comp_dsc_setup(comp_dsc, dsc_cfg);
>> +	}
> 
> [Severity: High]
> In the loop above, mtk_ddp_comp_start() is called for all components, which
> would execute mtk_dsc_start() and set the DSC_EN bit. Since
> mtk_ddp_comp_dsc_setup() is only called after this loop finishes, does this
> enable the DSC IP hardware before its configuration registers are initialized?
> 
>> diff --git a/drivers/gpu/drm/mediatek/mtk_disp_dsc.c b/drivers/gpu/drm/mediatek/mtk_disp_dsc.c
>> --- /dev/null
>> +++ b/drivers/gpu/drm/mediatek/mtk_disp_dsc.c
> [ ... ]
>> +void mtk_dsc_stop(struct device *dev)
>> +{
>> +	struct mtk_dsc *disp_dsc = dev_get_drvdata(dev);
>> +
>> +	writel(0, disp_dsc->reg + DISP_REG_DSC_CON);
>> +}
> 
> [Severity: High]
> When the hardware is stopped here, the disp_dsc->dsc_config_done flag isn't
> cleared. If the display pipeline is later restarted in a non-DSC mode, will
> this stale flag cause mtk_dsc_start() to skip the bypass mode setup and
> incorrectly enable the compression hardware?
> 
>> diff --git a/drivers/gpu/drm/mediatek/mtk_dsi.c b/drivers/gpu/drm/mediatek/mtk_dsi.c
>> --- a/drivers/gpu/drm/mediatek/mtk_dsi.c
>> +++ b/drivers/gpu/drm/mediatek/mtk_dsi.c
[...]

Thanks for this patchset, I'm using it to bring up mainline on a Moto
Pad 2026 (MT6835). I ran into sashiko's flagged first issue on real
hardware and saw a consequence of the stale dsc_config_done flag
(second issue) when re-enabling the display in DSC mode without 
switching to non-DSC (needed to get touch working...)

First enable: mtk_dsc_start() sees !dsc_config_done and starts DSC in
bypass.
Later enables: mtk_dsc_stop() wrote CON = 0 without clearing
dsc_config_done, so mtk_dsc_start() sets EN on a cleared control 
register.

In both cases mtk_dsc_setup() then disables and re-enables DSC_EN mid-
-stream after the loop. The panel receives a malformed stream for a 
moment at every enable, on this hardware the panel can't recover from
that unless it is reinitialized, showing some snow/static patterns.
Manually toggling DSC_EN off and back on mid-stream reproduces the same
garbled state until the panel is reinitialized. 

Moving mtk_ddp_comp_dsc_setup() before the config/start loop fixes this
on my hardware (clearing dsc_config_done in mtk_dsc_stop() would still be
needed for switching back to non-DSC.)

Thanks,
Haipeng
