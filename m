Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 490E8606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:28:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yf+6+rrp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B593A10E64A;
	Fri, 18 Dec 2026 17:28:18 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 53C7210E64A
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 17:28:12 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id D35C7C026E9;
 Fri, 18 Dec 2026 17:28:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 9EEEE6044E;
 Fri, 18 Dec 2026 17:28:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 72626103C1006; Fri, 18 Dec 2026 18:27:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797614884; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=fmjsgYmG1kxVt1OhdXW6cfJLDIJyeeV1CBrAckIunzA=;
 b=yf+6+rrpJGvmcww1ZWTcGh4//Ex5YttLNZ4be3aaWklcjsEndoHLsye3IgWhCuRD004TLQ
 0AA2Odi4bkXx6ulGmGjMRuZ6Ta1km/sKwFPWQWyiK3ZJ5O5lj0QzuxbZFJx3zsBlKZ6tTd
 3XhaGM1EVzu5pLZAD++WuzTItu3riRFkR6upTiyXeAJSwFol22v+exjQ8qTH+rT/i77ppS
 PvS3RJ0WWOZ6saQ8bRSSrgIulz5y09iRhXANDTNmyPT9RLDP21i0G+bzA5qD8+2mAXyUDX
 /aZ0eeGdbOz33US9yWWogeBTnRsOaY4/gTz+nV2MD8xCGzVbJt7VbIsIdSAweg==
Message-ID: <5ef0c3d0-fdef-4923-b6d3-1a099ff432c4@bootlin.com>
Date: Fri, 18 Dec 2026 18:27:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/vkms: fix CPU lockup when a commit spans two CRTCs
To: Oarora Etimis <oaroraetimis@gmail.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 =?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito89@gmail.com>,
 Harry Wentland <harry.wentland@amd.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Joel Winarske <joel.winarske@gmail.com>
References: <20261218-vkms-lock-scope-v2-1-3b7cfe30f337@gmail.com>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261218-vkms-lock-scope-v2-1-3b7cfe30f337@gmail.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 18/12/2026 à 14:26, Oarora Etimis a écrit :
> Hold vkms_output->lock across event handling and the composer_state
> update in vkms_crtc_atomic_flush(), drop the now empty
> vkms_crtc_atomic_begin() hook, and keep event_lock under the output
> lock.  With two CRTCs in one commit this avoids the old begin/flush
> split re-enabling interrupts while the second output lock was held and
> deadlocking the vblank hrtimer.
> 
> Fixes: 64229b846a7e ("drm/vkms: Allow to attach connectors and encoders via configfs")
> Cc: stable@vger.kernel.org # v6.19+
> Reported-by: Joel Winarske <joel.winarske@gmail.com>
> Link: https://lore.kernel.org/all/CABKMkP+JCX7V_WPM4u4bVFU4ZKxeQY3Ax7nnLrMk9E5V8jMf5Q@mail.gmail.com/
> Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>


> ---
> Joel's configfs two-CRTC reproducer triggers lockdep on
> vkms_output->lock, or a CPU stall in the vblank hrtimer without lockdep.
> 
> Stable backport note: v6.19 uses struct drm_atomic_state * in
> atomic_flush(), so context adaptation is needed there.
> ---
> Changes in v2:
> - Also hold vkms_output->lock across event handling in atomic_flush(),
>    keeping event_lock under it.
> - Link to v1: https://patch.msgid.link/20261218-vkms-lock-scope-v1-1-f01390694a12@gmail.com
> ---
>   drivers/gpu/drm/vkms/vkms_crtc.c | 16 ++--------------
>   1 file changed, 2 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
> index ab8ef23d93c4..42c278760f4b 100644
> --- a/drivers/gpu/drm/vkms/vkms_crtc.c
> +++ b/drivers/gpu/drm/vkms/vkms_crtc.c
> @@ -159,23 +159,13 @@ static int vkms_crtc_atomic_check(struct drm_crtc *crtc,
>   	return 0;
>   }
>   
> -static void vkms_crtc_atomic_begin(struct drm_crtc *crtc,
> +static void vkms_crtc_atomic_flush(struct drm_crtc *crtc,
>   				   struct drm_atomic_commit *state)
> -	__acquires(&vkms_output->lock)
>   {
>   	struct vkms_output *vkms_output = drm_crtc_to_vkms_output(crtc);
>   
> -	/* This lock is held across the atomic commit to block vblank timer
> -	 * from scheduling vkms_composer_worker until the composer is updated
> -	 */
> +	/* Keep event handling and composer_state update atomic for vblank. */
>   	spin_lock_irq(&vkms_output->lock);
> -}
> -
> -static void vkms_crtc_atomic_flush(struct drm_crtc *crtc,
> -				   struct drm_atomic_commit *state)
> -	__releases(&vkms_output->lock)
> -{
> -	struct vkms_output *vkms_output = drm_crtc_to_vkms_output(crtc);
>   
>   	if (crtc->state->event) {
>   		spin_lock(&crtc->dev->event_lock);
> @@ -191,13 +181,11 @@ static void vkms_crtc_atomic_flush(struct drm_crtc *crtc,
>   	}
>   
>   	vkms_output->composer_state = to_vkms_crtc_state(crtc->state);
> -
>   	spin_unlock_irq(&vkms_output->lock);
>   }
>   
>   static const struct drm_crtc_helper_funcs vkms_crtc_helper_funcs = {
>   	.atomic_check	= vkms_crtc_atomic_check,
> -	.atomic_begin	= vkms_crtc_atomic_begin,
>   	.atomic_flush	= vkms_crtc_atomic_flush,
>   	.atomic_enable	= drm_crtc_vblank_atomic_enable,
>   	.atomic_disable	= drm_crtc_vblank_atomic_disable,
> 
> ---
> base-commit: 9d3951739d71e676a1be144df83b6e3fcb6ef78a
> change-id: 20261218-vkms-lock-scope-77f74f231121
> 
> Best regards,
> --
> Oarora Etimis <oaroraetimis@gmail.com>
> 

