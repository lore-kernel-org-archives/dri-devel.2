Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A2A606A330
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Kaxk+sCX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8FC9B112098;
	Wed,  9 Dec 2026 09:29:50 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DDDC41120B2
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 09:29:44 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 019FF1A19E7;
 Wed,  9 Dec 2026 09:29:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id CB9E3601DE;
 Wed,  9 Dec 2026 09:29:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 20DBF11ED084E; Wed, 09 Dec 2026 10:29:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796808582; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=IFSijaDrha19vOepSkJKUywAD4k0ElY5At1pXi++Fss=;
 b=Kaxk+sCXAQklKkAteJqfSMwCg4OrnVvshPYMw8QxACPALbjBr56j8VvNeTVN2Cmi3akyU5
 JuYdsgLt48DA3oSpgTF/o7g+2M9boHVrTQjT6MnE3ykBrrLftXduVsURRbbCcc9+NZDwBR
 9goCSKKk+PyUGe0PGFmt5Ekkv2xsmB+gV480rV9ACz9xklYoRQvK8+M4oIyG4GZuzN9lQH
 CIabjDJCAPBKQc8zTPqp+IPIeOvxAVXYfebt0uyNwNtLpsBsXa9ob13FeE+zwFtuNpTKF2
 +uvHfhhxjlEK1U39HbxW6vOiDLOVRutAlcnkDv2S2d5SQOkGKn5RMhoiKT484A==
Message-ID: <7ebfbc59-2ecb-4b38-9a57-3c78af5811d5@bootlin.com>
Date: Wed, 9 Dec 2026 10:29:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v4 2/3] drm/panel: ilitek-ili9881c: Add support for
 two-lane configuration
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
References: <20261208-feature_sfto340xc-v4-0-f1d2d843788f@bootlin.com>
 <20261208-feature_sfto340xc-v4-2-f1d2d843788f@bootlin.com>
 <sashiko-outbox-256926@kernel.org>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-256926@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/26 16:40, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/panel: ilitek-ili9881c: remote data-lanes overrides
>    2-lane panels to 4
> - [Medium] drm/panel: ilitek-ili9881c: 3-lane DT falls back to 4 lanes
>    in probe
> --
> 
> commit bbe12662b2a8e83d6d9ed6ebb47fce8eec47887c
> Author: Kory Maincent <kory.maincent@bootlin.com>
> 
> drm/panel: ilitek-ili9881c: Add support for two-lane configuration
> 
> This commit adds two-lane DSI support to the ILI9881C panel driver by
> programming page 1 register 0xB7 when configured for two lanes, and reads
> the lane count from the remote endpoint's data-lanes property with the
> panel descriptor as a fallback.
> 
>> diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
>> index 0854c4cf7ebd7..f0fa2f995bbdc 100644
>> --- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
>> +++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
> 
> [ ... ]
> 
>> @@ -3012,14 +3024,20 @@ static int ili9881c_dsi_probe(struct mipi_dsi_device *dsi)
>>   	if (ret)
>>   		return ret;
>>   
>> +	dsi->mode_flags = ctx->desc->mode_flags;
>> +	dsi->format = MIPI_DSI_FMT_RGB888;
>> +	ret = drm_of_get_data_lanes_count_remote(dsi->dev.of_node, 0, -1, 2, 4);
>> +	if (ret < 0 || ret == 3) {
>> +		dev_info(&dsi->dev, "No or wrong devicetree lanes number\n");
>> +		dsi->lanes = ctx->desc->lanes;
> 
> [Severity: Medium]
> Should an explicit 3-lane remote endpoint fall back to ctx->desc->lanes?
> 
> drm_of_get_data_lanes_count_remote() only returns 3 when the remote
> endpoint specifies three data-lanes.  On a 4-lane panel descriptor, falling
> back sets dsi->lanes to 4 on a 3-lane host, either failing attach with
> -EINVAL or driving an unwired lane instead of rejecting it or using 2 lanes.
> 
> Also, since port and data-lanes are optional in the binding, valid device
> trees that omit them will log "No or wrong devicetree lanes number" on
> every boot.

Yes but either we report nothing if there is something wrong, or we 
report it every times it's not described. There is no way to differ 
between no data-lanes property or a wrong one.

>> +	} else {
>> +		dsi->lanes = ret;
>> +	}
> 
> [Severity: Medium]
> Can this overwrite dsi->lanes to 4 on panels that only support 2 lanes?

Yes, but I think the devicetree should prevail on the driver config.
As data-lanes parameter devicetree was not parsed until now I don't 
think will be a lots of it in the devicetree.

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

