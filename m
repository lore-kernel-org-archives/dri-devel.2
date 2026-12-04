Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5833B606C70D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 18:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1gJueQhP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C897110EC5E;
	Fri,  4 Dec 2026 18:05:48 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3179310E16B
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 18:05:42 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 8C44F1A195C;
 Fri,  4 Dec 2026 18:05:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 6239F603C4;
 Fri,  4 Dec 2026 18:05:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6516511EA1830; Fri, 04 Dec 2026 19:05:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796407535; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=5140Ew8jUrncCWfAjP3mvPoO+8Uy+f959UX8Y4z9Sfk=;
 b=1gJueQhP+V1gIlOcBkGGH+I+uNjuFcTuOKRffNdcAN0Eek3nspkGkTbAGMpjVayejTJm0J
 2s2mLbF3QyMerpSaa+YEhAggKVrZCGw+MKU0RCrMjfbNKnM0XCtTRs3rjyGOMwqY1XaedM
 PclTpkHxyl2fDhrnZ2TmWCETmWkN8f6DgY9qR1XrnhHZ0W+KCoE91I9Yb+VwTSiJ9elJrQ
 BbUu7N34NwmA/QXU1a9f1dhIvmt9FcnH7Ux8K5HYsUyidotvnEv+a8KMOnEG1umHZwnV2c
 ApsOrWP+oXbGSG5qv923h+hhISHtUozvXac/a83T6hIOQtba9t7JhXqEuX4oJw==
Message-ID: <b65860c0-321a-4834-a0a4-9054f061120c@bootlin.com>
Date: Fri, 4 Dec 2026 19:05:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v3 2/3] drm/panel: ilitek-ili9881c: Add support for
 two-lane configuration
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
References: <20261204-feature_sfto340xc-v3-0-2417aeda6126@bootlin.com>
 <20261204-feature_sfto340xc-v3-2-2417aeda6126@bootlin.com>
 <sashiko-outbox-250316@kernel.org>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-250316@kernel.org>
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



On 12/4/26 18:28, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] drm/panel: ilitek-ili9881c: ili9881c_dsi_probe() attaches with
>    0 lanes
> - [Low] drm/panel: ilitek-ili9881c: missing newlines in
>    ili9881c_dsi_probe() logs
> --
> 
> commit e899140e568f50f7b97bce08c9f86acfc451c3c2
> Author: Kory Maincent <kory.maincent@bootlin.com>
> 
> drm/panel: ilitek-ili9881c: Add support for two-lane configuration
> 
> This commit adds support for two-lane configuration in the ILI9881c panel
> driver and reads the lane count from the remote DSI endpoint when the panel
> descriptor omits it.
> 
>> diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
>> index 0854c4cf7ebd7..a858830c9f520 100644
>> --- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
>> +++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
> 
> [ ... ]
> 
>> @@ -3012,13 +3024,22 @@ static int ili9881c_dsi_probe(struct mipi_dsi_device *dsi)
>>   	if (ret)
>>   		return ret;
>>   
>> -	ret = devm_drm_panel_add(&dsi->dev, &ctx->panel);
>> -	if (ret)
>> -		return ret;
>> -
>>   	dsi->mode_flags = ctx->desc->mode_flags;
>>   	dsi->format = MIPI_DSI_FMT_RGB888;
>>   	dsi->lanes = ctx->desc->lanes;
>> +	if (!dsi->lanes) {
>> +		ret = drm_of_get_data_lanes_count_remote(dsi->dev.of_node, 0, -1, 2, 4);
>> +		if (ret < 0)
>> +			dev_info(&dsi->dev, "No lanes number described");
>> +		else if (ret != 2 && ret != 4)
>> +			dev_warn(&dsi->dev, "Wrong lanes number");
> 
> [Severity: Low]
> Both dev_info() and dev_warn() strings are missing a trailing '\n', unlike
> the other log messages in this driver.

Oops indeed.

>> +		else
>> +			dsi->lanes = ret;
>> +	}
>> +
>> +	ret = devm_drm_panel_add(&dsi->dev, &ctx->panel);
>> +	if (ret)
>> +		return ret;
>>   
>>   	return devm_mipi_dsi_attach(&dsi->dev, dsi);
>>   }
> 
> [Severity: High]
> Can this call devm_mipi_dsi_attach() with dsi->lanes set to 0?
>
> When ctx->desc->lanes is 0 and the remote endpoint omits data-lanes or
> specifies an unsupported count such as 3, ili9881c_dsi_probe() logs a
> message and falls through without setting dsi->lanes or returning an error.
> 
> DSI host drivers assume device->lanes >= 1: vc4_dsi_host_attach() divides
> by dsi->lanes directly, causing a divide-by-zero oops during attach, and
> dw_mipi_dsi_get_minimum_lbcc() indexes minimum_lbccs[dsi->lanes - 1],
> causing an out-of-bounds read.
> 
> Also, drm_of_get_data_lanes_count_remote() returns -EINVAL for out-of-range
> counts as well as missing properties, so the ret < 0 branch misreports
> invalid lane counts as missing.  Returning an error on both failure
> branches, as jadard_dsi_probe() does, avoids attaching with zero lanes.

I can't do that, because this will broke panel like the kd050hdfia020 
which have no lanes number described in the descriptor and maybe no 
data-lanes devicetree parameter.

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

