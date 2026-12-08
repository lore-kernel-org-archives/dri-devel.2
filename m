Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19FD1606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=F9N/92gs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 839C610FCD7;
	Tue,  8 Dec 2026 16:28:56 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B501810FCD7
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 16:28:49 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bb85e07aadso55309595e9.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 08:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796747328; x=1797352128; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FkL+O/DKaKNISlORThAd4kga+YxrELHhc717qQ2DiH4=;
 b=F9N/92gsBm0Hd1VNfV6xdM1yCIF5CZsiUDlg99RjhXIyO6x32LvOsabPUZaTbM5aUu
 EGCX8FhE67MRycMVUUhJ/LA1KI8CaYTR6viE22f/juXMCp+Uqt8BNMmcd5QzWE1DiZYe
 9v9zOaJsjA7/GS7A107d8m8kYI+4amphUnJTpsCwJ5XKxTTVSJ9poSScpqohTHtRlGrW
 WtHtzV9zvuHbS8beHz/M1e5K/4oufuziw9RYcLJCt928oJGyTcz292Obqb1wtNWW7uWq
 BkWa/7L10Ac5srht/tHyWVacAZf+6R8x6eXPbZVtwdt889G/TbvgEC9ObgQoxh+4gpB0
 dTSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796747328; x=1797352128;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FkL+O/DKaKNISlORThAd4kga+YxrELHhc717qQ2DiH4=;
 b=HYxnPEwu2GzFv7kFQXIigciNwG7ZnxlMWuY17B3hc5mEHQuxQWpNrTpZk0Bi7gFGfD
 Fzb5REyDdFLg6T5rvgThBEmyUiWzLfkd6FfQxBEaDeI5ewXK1+dfvU3jL01XACCCyYoH
 hhMD5fvDC2eGOiJWUOEy7ADumhhtVVRkiFpw/IxAmBEtdfm2FrVHFopBTmyKfteb0dO7
 PEyDCl7Mp1nT4l9qDRDowLvXj+Crt3H6Tqeg0kj0V0SU1pdBfk0/9IUgf+yVbAkpYG9c
 JA+S6l9ROZVwVb/eRY3jMo48nrlAsmFYC3MnWiu7YvQJ80sFNCRIlTPGpCjLjRkDYcsH
 D0fQ==
X-Gm-Message-State: APuU4Z+8T7OXl/jLINNd/2nm5y9kYjaQb0T1Xah6ZELBEWVekR2fc+Oa
 2ofsUehfNjCUMoENPq2VOMD5yw83u1VwpiomeFtgKJ1jHDb7H3RQnMpOW/FIhicW310=
X-Gm-Gg: AZFdTZexUslD14BrTmYXTw0BaBGdEM/Zs2gxpW+AuiyP+WkXbbqQCR6+22fcZ2HL3+p
 eq9q928hVY9RiOsh1Fihmw6QafSNgOOaQaG5Xq2nfQsrXx6BZfsTkdNEmnChTAbqET87GSCJbnJ
 YCFo3+YjNnW23IsAhkW1vVyeNGKj2USW+uva0B23HgL7mynF1OVhEu1BL9OLCOKnWiegQLor5zP
 gi3K+DsZFyjNH8n4yZTVjxabrCeEKkplywJhsocHIWs3TXWFWqx4zahn/QZ+Nvj+ssxCLG+Ugsj
 QIiMgorTEHBSkvSxgU3+WhLxZ9gE1hVaUgB25Fr5BbFw25wwqqo1NfyWP5mxrzmg6rNfgQT/Ako
 E07yBpvTjCKaDBSUPzkwn0qh/OuBv2LLzEDlbbyU6oSKeMiMEWXwP5JOHDrEZzEfSMUV0E67akg
 arKP/bYxgL/mWtATxLkrkD3y3TqqVFvyiDmnFtOyBPMbJXz/cvH5F8accSAfLX8YvaD+qmN1PlV
 axPgTMheVLQJDzuaHGSC/8bUMeGGY8xX8Gd0qOxksklue9Zpv3M4i6rbEMBotNvTpUPw+xKaSx1
 WTwkRkoVyxb0YE46YJt41r74CzWpQ9ds7ifeydVXnJ8YDyO0GFFQ/zZpzbdZsVREOOyk8Eg5qhx
 IefyJpDeMOaAmlMD+WJjhiBF16vg5
X-Received: by 2002:a05:600c:8b10:b0:4bb:5de1:e92c with SMTP id
 5b1f17b1804b1-4bbeb8bf30amr285513985e9.26.1796747327813; 
 Tue, 08 Dec 2026 08:28:47 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5?
 ([2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07bf5325sm56702595e9.1.2026.12.08.08.28.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 08:28:47 -0800 (PST)
Message-ID: <dbf0980c-4c48-4aba-b1be-ff95a581ce60@linaro.org>
Date: Tue, 8 Dec 2026 17:28:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: neil.armstrong@linaro.org
Subject: Re: [PATCH v5 08/11] drm/meson: publish pending plane updates with
 the flip event
To: sashiko-reviews@lists.linux.dev, Guillaume La Roque <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
 <20261207-meson-g12a-osd2-v5-8-b51b88720aa7@baylibre.com>
 <sashiko-outbox-254912@kernel.org>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <sashiko-outbox-254912@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 20:39, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/meson: meson_atomic_commit() wedges flips after flip_done
>    timeout
> - [Medium] drm/meson: missing synchronize_irq() in CRTC disable races
>    with vblank IRQ
> --
> 
> commit ab08e43a57b16669e1d78ae3e195127df508dd0b
> Author: Guillaume La Roque <glaroque@baylibre.com>
> 
> drm/meson: publish pending plane updates with the flip event
> 
> This patch moves flip event queuing from atomic_begin into atomic_flush
> under event_lock, delivers it after programming OSD and VD1 in the
> vblank IRQ, and waits for flip completion before reusing the register
> cache or cleaning up old framebuffers.
> 
>> diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
>> index 70acb034b8125..b92fed015c396 100644
>> --- a/drivers/gpu/drm/meson/meson_crtc.c
>> +++ b/drivers/gpu/drm/meson/meson_crtc.c
> 
> [ ... ]
> 
>> @@ -177,10 +189,11 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
>>   	spin_lock_irqsave(&priv->drm->event_lock, flags);
>>   	priv->viu.osd[0].enabled = false;
>>   	priv->viu.osd[0].commit = false;
>> -	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>>   
>>   	priv->viu.vd1_enabled = false;
>>   	priv->viu.vd1_commit = false;
>> +	meson_crtc_send_pending_event(crtc);
>> +	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>>   
>>   	if (crtc->state->event && !crtc->state->active) {
>>   		spin_lock_irq(&crtc->dev->event_lock);
>> @@ -213,6 +226,7 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
>>   	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
>>   			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0,
>>   			    priv->io_base + _REG(VPP_MISC));
>> +	meson_crtc_send_pending_event(crtc);
>>   	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>>   
>>   	if (crtc->state->event && !crtc->state->active) {
> 
> [ ... ]
> 
>> @@ -672,19 +674,27 @@ void meson_crtc_irq(struct meson_drm *priv)
>>   		if (meson_crtc->enable_vd1)
>>   			meson_crtc->enable_vd1(priv);
>>   
>> -		priv->viu.vd1_commit = false;
>>   	}
>> +	priv->viu.vd1_commit = false;
>>   
>> -	if (meson_crtc->vsync_disabled)
>> +	vsync_disabled = READ_ONCE(meson_crtc->vsync_disabled);
>> +	/* Complete only the event associated with the updates just applied. */
>> +	if (!vsync_disabled) {
>> +		event = meson_crtc->event;
>> +		meson_crtc->event = NULL;
>> +	}
>> +
>> +	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>> +
>> +	if (vsync_disabled)
>>   		return;
>>   
>>   	drm_crtc_handle_vblank(priv->crtc);
>>   
>>   	spin_lock_irqsave(&priv->drm->event_lock, flags);
>> -	if (meson_crtc->event) {
>> -		drm_crtc_send_vblank_event(priv->crtc, meson_crtc->event);
>> +	if (event) {
>> +		drm_crtc_send_vblank_event(priv->crtc, event);
>>   		drm_crtc_vblank_put(priv->crtc);
>> -		meson_crtc->event = NULL;
>>   	}
>>   	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>>   }
> 
> [Severity: Medium]
> Can an in-flight vblank IRQ race with CRTC disable and deliver the old
> flip event out of order after the disable event?
> 
> When a previous flip times out in drm_atomic_helper_wait_for_dependencies(),
> meson_crtc->event is still pending when CRTC disable runs.  Neither
> meson_g12a_crtc_atomic_disable() nor meson_crtc_atomic_disable() calls
> synchronize_irq(priv->vsync_irq) after drm_crtc_vblank_off():
> 
> CPU0 (CRTC disable)               CPU1 (<hardirq>)
>                                    meson_crtc_irq()
>                                      spin_lock(&event_lock)
>                                      event = meson_crtc->event
>                                      meson_crtc->event = NULL
>                                      spin_unlock(&event_lock)
> drm_crtc_vblank_off()
> spin_lock(&event_lock)
> meson_crtc_send_pending_event()
>    /* meson_crtc->event is NULL */
> spin_unlock(&event_lock)
> drm_crtc_send_vblank_event(
>      crtc->state->event)
>                                      drm_crtc_handle_vblank()
>                                      spin_lock(&event_lock)
>                                      drm_crtc_send_vblank_event(event)
>                                        <-- old flip event sent late
>                                      drm_crtc_vblank_put()
>                                      spin_unlock(&event_lock)
> 
> When AFBC is active (vsync_forced is true), meson_crtc_disable_vblank()
> also leaves vsync_disabled false and the IRQ enabled, so an IRQ can still
> detach meson_crtc->event even after drm_crtc_vblank_off().
> 
> In addition, meson_crtc_irq() checks vsync_disabled only after programming
> OSD1/AFBCD and VD1, so an in-flight IRQ can re-enable them after
> drm_crtc_vblank_off() with nothing disabling them on G12A DPMS-off.
> 
> Calling synchronize_irq(priv->vsync_irq) after stopping vblank interrupts
> on disable (including when vsync_forced is set) would close these races.
> 
>> diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
>> index 9a766993c2014..0f1552cd1875a 100644
>> --- a/drivers/gpu/drm/meson/meson_drv.c
>> +++ b/drivers/gpu/drm/meson/meson_drv.c
> 
> [ ... ]
> 
>> @@ -109,14 +110,56 @@ meson_fb_create(struct drm_device *dev, struct drm_file *file,
>>   	return ERR_PTR(ret);
>>   }
>>   
>> +static int meson_atomic_commit(struct drm_device *dev,
>> +			       struct drm_atomic_commit *state, bool nonblock)
>> +{
>> +	struct drm_crtc_state *old, *new;
>> +	struct drm_crtc *crtc;
>> +	int i, ret;
>> +
>> +	/* A running CRTC has one register cache and one pending event. */
>> +	for_each_oldnew_crtc_in_state(state, crtc, old, new, i) {
>> +		if (!old->active || drm_atomic_crtc_needs_modeset(new) ||
>> +		    !old->commit || completion_done(&old->commit->flip_done))
>> +			continue;
>> +
>> +		if (nonblock)
>> +			return -EBUSY;
>> +
>> +		/* Input fences can delay programming the previous flip. */
>> +		ret = wait_for_completion_interruptible(&old->commit->hw_done);
>> +		if (ret)
>> +			return ret;
>> +
>> +		ret = drm_crtc_commit_wait(old->commit);
>> +		if (ret)
>> +			return ret;
>> +	}
>> +
>> +	return drm_atomic_helper_commit(dev, state, nonblock);
>> +}
> 
> [Severity: Medium]
> Can meson_atomic_commit() permanently wedge non-modeset commits after a
> single flip_done timeout?
> 
> After a timeout in drm_atomic_helper_wait_for_flip_done(),
> drm_atomic_helper_commit_cleanup_done() removes the timed-out commit from
> crtc->commit_list, but crtc->state->commit still points to it with
> flip_done unsignaled.
> 
> Because meson_atomic_commit() checks old->commit before state swap and
> aborts on failure, every later nonblocking flip returns -EBUSY forever,
> and every blocking flip sleeps uninterruptibly for 10*HZ in
> drm_crtc_commit_wait() and fails with -ETIMEDOUT until a full modeset.
> 
> In normal operation, this also duplicates drm_atomic_helper_commit():
> stall_checks() already returns -EBUSY for overlapping nonblocking commits,
> and drm_atomic_helper_wait_for_dependencies() waits for old->commit before
> meson_atomic_commit_tail() runs (logging and continuing on timeout).
> 
> Even without a timeout, calling drm_crtc_commit_wait() here holds modeset
> locks across an uninterruptible wait and stalls input-fence pipelining.
> Using drm_atomic_helper_commit directly (and draining any stale
> meson_crtc->event in meson_crtc_atomic_flush()) avoids both problems.
> 

Send a followup fix to mitigate those.

Neil
