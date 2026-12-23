Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F19606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=W1iAHRu6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96B4510F163;
	Wed, 23 Dec 2026 10:18:08 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A5B510F083;
 Wed, 23 Dec 2026 10:18:02 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 796C74E414D4;
 Wed, 23 Dec 2026 10:18:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 345506088F;
 Wed, 23 Dec 2026 10:18:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 57FF5103C100A; Wed, 23 Dec 2026 11:17:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1798021078; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=bm3kFdqKS1F63kl2+UPXm+n94xteiroKbb/ecmT08OU=;
 b=W1iAHRu6CGYdtrDtDb3U4Rzoh4BYmL07mghjqH2slO9647zJu5Z36qitiFXCe6FewrBngX
 FVnHEUrWEPK4C1YB7oNnDTbJ7Ru5PBKChZM2NHCCC/qaayj5Z5Gu2CatnWtCXEHXogzjIr
 uBKlLflgQ6hXMRuJZ8X7u3R0vix83b1FvNbxSBTi6WcpEZEuX6MBwOFxPLkeHSoAoXS+5a
 sM9RV5wTCDm9cYloYUYb1V/JtMnXyRFNZ8ODkieQetmGGz+W4K30bnOcUaLX9pv2Wd1SXL
 j58+DnUgX/6kKokU7gsGJHV1HGXlQTQbLx665+tQtPv67zXIGdx30GPPY2BwNA==
Message-ID: <45dfb446-3857-4b05-a513-6ceca38033a7@bootlin.com>
Date: Wed, 23 Dec 2026 11:17:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v2 01/10] drm/dp: Move max DPRX link rate helper out of
 i915
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 Louis Chauvet <louis.chauvet@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Mark Yacoub <markyacoub@google.com>, Sean Paul <seanpaul@google.com>,
 Manasi Navare <navaremanasi@google.com>,
 Drew Davenport <ddavenport@google.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
References: <20261125-feat_move_i915_helper-v2-0-aa04d39bc415@bootlin.com>
 <20261125-feat_move_i915_helper-v2-1-aa04d39bc415@bootlin.com>
 <179795865565.362218.9987237846579725559.b4-review@b4>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <179795865565.362218.9987237846579725559.b4-review@b4>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/22/26 17:57, Luca Ceresoli wrote:
> Hi Kory,
> 
>> Move the drm_dprx_max_rate() helper from the i915 driver into the
>> generic DRM helpers. It returns the maximum DPRX link rate, either from
>> the DP tunnel capabilities when bandwidth allocation is enabled or from
>> the DPCD DP_MAX_LINK_RATE register.
>>
>> Keep the Intel eDP HBR2 limitation quirk handling in the driver.
>>
>> Signed-off-by: Kory Maincent <kory.maincent@bootlin.com>
>>
>> diff --git a/drivers/gpu/drm/display/drm_dp_helper.c b/drivers/gpu/drm/display/drm_dp_helper.c
>> index c22a62169920..b090769071a4 100644
>> --- a/drivers/gpu/drm/display/drm_dp_helper.c
>> +++ b/drivers/gpu/drm/display/drm_dp_helper.c
>> @@ -37,6 +37,7 @@
>>
>>   #include <drm/display/drm_dp_helper.h>
>>   #include <drm/display/drm_dp_mst_helper.h>
>> +#include <drm/display/drm_dp_tunnel.h>
> 
> Looks like this patch is making drm_dp_helper depend on drm_dp_tunnel in
> the code, but not in Kconfig. Did you try an allmodconfig build?
 >
> Also, there is already the reverse dependency in Kconfig:
> 
>    config DRM_DISPLAY_DP_TUNNEL
>            bool
>            select DRM_DISPLAY_DP_HELPER
> 
> So I think this patch would create a circular dependency, no?

There shouldn't be a circular dependency, the patch adds no Kconfig 
config. The code dependency is optional, drm_dp_tunnel.h provides static 
inline no-op stubs when CONFIG_DRM_DISPLAY_DP_TUNNEL=n and the full 
functions when CONFIG_DRM_DISPLAY_DP_TUNNEL=y
I verified with an allmodconfig build, it compiles cleanly.

...

>> -static int max_dprx_rate(struct intel_dp *intel_dp)
>> -{
>> -	struct intel_display *display = to_intel_display(intel_dp);
>> -	int max_rate;
>> -
>> -	if (intel_dp_tunnel_bw_alloc_is_enabled(intel_dp))
>> -		max_rate = drm_dp_tunnel_max_dprx_rate(intel_dp->tunnel);
>> -	else
>> -		max_rate = drm_dp_bw_code_to_link_rate(intel_dp->dpcd[DP_MAX_LINK_RATE]);
>> -
>> -	/*
>> -	 * Some platforms + eDP panels may not reliably support HBR3
>> -	 * due to signal integrity limitations, despite advertising it.
>> -	 * Cap the link rate to HBR2 to avoid unstable configurations for the
>> -	 * known machines.
>> -	 */
>> -	if (intel_dp_is_edp(intel_dp) && intel_has_quirk(display, QUIRK_EDP_LIMIT_RATE_HBR2))
>> -		max_rate = min(max_rate, 540000);
>> -
>> -	return max_rate;
>> -}
> 
> It would be nice to split this in two: move the code to dp_helper with
> minimal changes to intel_dp.c, then inline max_dprx_rate() into the
> caller. This would make the diff more readable.
Ok if you prefer I will.

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

