Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC15D606A698
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=cG5dVmaf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D86010E21D;
	Wed,  9 Dec 2026 12:20:40 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74F8D10E21D
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 12:20:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796818832;
 bh=97zEWiE7YQ3avb0vArMNLejEANYWPkTjzWfb1ERFyD8=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=cG5dVmafNaC3JWfg95tXAijkDa1zkhfnaI9ENwmxlpGUes+/SwJYb2q4ws2Lpl5js
 7jcgA7QwnONmfORmZnQPWAO2IWxoLXWjyIkcGfNe2AJ9aDjQXklyZRl/tWFFALWk+x
 KGTLmMmx+0bsyNl5cbnq4emH+tPZ25UCHY7XUdYhkXW4ThaFQxtaZac5L6BHm6tr/l
 u3VGgI9a4ViKNh1bQFMAcHmo+qhRPEDGlXfaT7MJkgSIHFlrrKL1INyKFZLvRdaJ/F
 kUU2w25y9f5YSOcUWKRyFzFpUZ47sZN7Qz6RzjxzR59GipEpzBihi2j8Cb+qHnl95p
 e409yAwskF06A==
Received: from [100.64.1.21] (unknown [100.64.1.21])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange x25519) (No client certificate requested)
 (Authenticated sender: kholk11)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 3A1C317E0549;
 Wed, 09 Dec 2026 13:20:32 +0100 (CET)
Message-ID: <23a116cd-f489-4099-b787-0aa0678c81a9@collabora.com>
Date: Wed, 9 Dec 2026 13:20:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 38/46] drm/mediatek: Enable bring-up of
 multi-controller CRTC paths
To: =?UTF-8?B?Q0sgSHUgKOiDoeS/iuWFiSk=?= <ck.hu@mediatek.com>,
 "chunkuang.hu@kernel.org" <chunkuang.hu@kernel.org>
Cc: "robh@kernel.org" <robh@kernel.org>,
 "tzimmermann@suse.de" <tzimmermann@suse.de>,
 "simona@ffwll.ch" <simona@ffwll.ch>, "mripard@kernel.org"
 <mripard@kernel.org>, "kernel@collabora.com" <kernel@collabora.com>,
 "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
 "maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "conor+dt@kernel.org" <conor+dt@kernel.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "krzk+dt@kernel.org" <krzk+dt@kernel.org>,
 "p.zabel@pengutronix.de" <p.zabel@pengutronix.de>,
 "airlied@gmail.com" <airlied@gmail.com>,
 =?UTF-8?B?SnVzdGluIFllaCAo6JGJ6Iux6IyCKQ==?= <Justin.Yeh@mediatek.com>,
 "matthias.bgg@gmail.com" <matthias.bgg@gmail.com>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 =?UTF-8?B?SmFzb24tSkggTGluICjmnpfnnb/npaUp?= <Jason-JH.Lin@mediatek.com>
References: <20260714114414.184512-1-angelogioacchino.delregno@collabora.com>
 <20260714114414.184512-39-angelogioacchino.delregno@collabora.com>
 <17aec3bcd6ace7f32b4196cd7d4beac7893f4057.camel@mediatek.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <17aec3bcd6ace7f32b4196cd7d4beac7893f4057.camel@mediatek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 10:21, CK Hu (胡俊光) wrote:
> On Tue, 2026-07-14 at 13:44 +0200, AngeloGioacchino Del Regno wrote:
>> Introduce support for actaully bringing up a full crtc path that
> 
> actually
> 

.....snip

>> +
>> +			/*
>> +			 * If this is a multi-controller path, link the follower
>> +			 * with the leader controller to make sure that any call
>> +			 * to Runtime PM acts on both.
> 
> Neither mmsys_dev nor mutex_dev has do pm runtime function.
> Remove these device link or implement these pm runtime.

There's no device-specific one, that's true - however, the generic one still stands
as this is used to keep the power domains on :-)

Cheers,
Angelo

> 
> Regards,
> CK
> 
>> +			 */
>> +			if (controller_priv->mmsys_dev != mtk_crtc->mmsys_dev)
>> +				device_link_add(controller_priv->mmsys_dev,
>> +						mtk_crtc->mmsys_dev,
>> +						DL_FLAG_PM_RUNTIME);
>> +
>> +			if (controller_priv->mutex_dev != priv->mutex_dev)
>> +				device_link_add(controller_priv->mutex_dev,
>> +						priv->mutex_dev,
>> +						DL_FLAG_PM_RUNTIME);
>> +			break;
>> +		}
>> +	}
>> +
>> +	return 0;
>> +}
>> +
> 
