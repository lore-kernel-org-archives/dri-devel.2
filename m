Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32DAD60D56E4
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Wprt45xB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8624310F954;
	Mon, 21 Dec 2026 17:48:16 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4D9F10F954
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 17:48:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797875288;
 bh=KZypWz9YI8YU5o+uNP1JCBIoeNaORsMN9lS1NVo/FeM=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=Wprt45xB3hYzTNUQm5skkVJIdiazmtBqtkDEdzUfP/ZUo9suT2QOdumKzkv3XbDjC
 8Fd74GA4JRijlAGp13Btx7T92I7Be3W3Z3CCWQt720usfkbM0KAaQmybOfYyHaVKbM
 GNaTVaGX0ioxjAcxhLYAIARRsozCiUgeaUv1COiWYLQ05iO3TDu9IL4q0dBZb6iktX
 Eb6VrSKcXUFW5GLjisgdIoxFCiMNu7QeGw7WRxezKbXZ7BDw/7D8c/qt5sRMk7nop0
 cZnZMVvwJqLyPbV/nef4sLuN0q2fH/hwpoua86aAl/iOtr2TeaU678jZkdvG2pYXA4
 QwaBLQna5oDhQ==
Received: from [100.64.0.241] (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange x25519) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 3EC4017E04DD;
 Mon, 21 Dec 2026 18:48:08 +0100 (CET)
Message-ID: <d78899cc-5d99-4730-acf8-f7f5ec273d5d@collabora.com>
Date: Mon, 21 Dec 2026 19:48:07 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] drm/display: hdmi-state-helper: Reject scrambled
 rates without sink SCDC
To: Alexey Charkov <alchark@flipper.net>, sashiko-reviews@lists.linux.dev,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org
References: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
 <20261221-hdmi-scdc-max-rate-v1-1-d0c2a13cb690@flipper.net>
 <sashiko-outbox-281515@kernel.org>
 <CAKTNdwE7upF=wKsB=MNyytssn49TY9YrLY5gUrjK8BWZrG-3qQ@mail.gmail.com>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <CAKTNdwE7upF=wKsB=MNyytssn49TY9YrLY5gUrjK8BWZrG-3qQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexey,

On 12/21/26 1:33 PM, Alexey Charkov wrote:
> On Mon, Dec 21, 2026 at 3:03 PM <sashiko-bot@kernel.org> wrote:
>>
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Low] drm/display: hdmi_clock_valid() omits info->is_hdmi in
>>   scrambling check
>> --
>>
>> commit e3b4dc1f771dfc3b8cd360e5f6654a71fdab80ec
>> Author: Alexey Charkov <alchark@flipper.net>
>>
>> drm/display: hdmi-state-helper: Reject scrambled rates without sink SCDC
>>
>> This commit rejects TMDS character rates above 340 MHz in hdmi_clock_valid()
>> when the sink does not advertise SCDC scrambling support.
>>
>> Link: https://lore.kernel.org/all/20260901193938.547E11F000E9@smtp.kernel.org/
>>
>>> diff --git a/drivers/gpu/drm/display/drm_hdmi_state_helper.c b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
>>> index 7cdb7ca3dc12f..0d56701611da4 100644
>>> --- a/drivers/gpu/drm/display/drm_hdmi_state_helper.c
>>> +++ b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
>>> @@ -566,6 +566,11 @@ hdmi_clock_valid(const struct drm_connector *connector,
>>>           clock > connector->hdmi.max_tmds_char_rate)
>>>               return MODE_CLOCK_HIGH;
>>>
>>> +     /* Rates above 340MHz need scrambling, which is set up through SCDC */
>>> +     if (clock > HDMI_1_3_TMDS_CHAR_RATE_MAX_HZ &&
>>> +         !info->hdmi.scdc.scrambling.supported)
>>> +             return MODE_CLOCK_HIGH;
>>
>> [Severity: Low]
>> Should this check also require info->is_hdmi (and info->hdmi.scdc.supported)
>> to match drm_scdc_sink_supports_scrambling()?
>>
>> drm_parse_cea_ext() parses HF-VSDB/HF-SCDB via drm_parse_hdmi_forum_scds()
>> independently of the HDMI 1.4 VSDB, so a malformed EDID with HF-VSDB/HF-SCDB
>> and SCDC_Present but no H14b-VSDB leaves info->is_hdmi false while setting
>> info->hdmi.scdc.scrambling.supported.
>>
>> In that case a >340 MHz 8 bpc RGB mode passes hdmi_clock_valid(), and
>> drm_connector_hdmi_enable_scrambling() then fails with -EINVAL at enable time
>> because drm_scdc_sink_supports_scrambling() requires info->is_hdmi, leaving
>> the link unscrambled.
> 
> I don't think this one is real. I've tried overriding the EDID on my
> 4k@120Hz monitor (dropping the HDMI 1.4 VSDB), and it detected the
> clock and locked all three channels with all error counters at 0 using
> a 3840x2160@60 mode in a now "DVI" mode. No errors, contrary to what
> Sashiko fears. None of this is spec compliant, of course.

Thanks for checking this out. The spec compliance is why I overlooked the
initial finding from Sashiko, so it's good that we have this covered now.

> I can add `!info->is_hdmi ||` to the check for v2 out of abundance of
> caution (it's cheap). `info->hdmi.scdc.supported` check is not needed,
> because `info->hdmi.scdc.scrambling.supported` can only be set when
> `info->hdmi.scdc.supported` is set anyways.

Yeah, if v2 is required you may add it, though I'd leave it out regardless.

Cristian
