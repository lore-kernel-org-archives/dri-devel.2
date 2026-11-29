Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BD6606A323
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 20:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FjciSJE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A759410E186;
	Sun, 29 Nov 2026 20:01:00 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2FF0110E186
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 20:00:54 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so6848104f8f.3
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 12:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795982452; x=1796587252; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9m6ZX46cBithgIcFTPRuiC71Dup3TLxhvFDZlRpFun8=;
 b=0FjciSJEHTJ69FOD8LDBBeAOHIWbNH4d2+9Guoxii+hpLrIbF3yMFBY2rvgkOc1J7l
 4W3xfr7/NMWi0hZf+gy+O/ETcKLWD2T1gB/aFZMxY0xVPeNeTe/cVSpDQ24n0tftjC6L
 lINE0VFP7lbrFX3Z4+wNTFrdj2YaCeAABTRLE2TKvzOSi4PbpW3hjJEQqtD7vkWfEr6K
 v/qVnhkduzGfdMytrF/k18pkIwWAE1Dha0b8IYI+JZta92AtQ/PZBGzghMVqYg+n7B4j
 35ZcqBtfm5ktoXxeV/E84LkXQAT3ie+Qm+7MJ4ZT3wstdn4He/GiZ1aVZVWbCglPKgi+
 PY9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795982452; x=1796587252;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9m6ZX46cBithgIcFTPRuiC71Dup3TLxhvFDZlRpFun8=;
 b=o7c20sxeOJHH0DMhpdui+o/wsBFcmic/74Pa6hJoeRLfAyD+koyfOBetTS2T5utPIV
 YQuyOBA1zWu/B2tK5pKJFkSHktVv/3bQYpombEoHbyAC1h7BopP55m0xPCJCwM58eG0k
 JaMZqawM7sJFtYlJoR5+lAgyAXg7dIdzz/WwTcRf37gr6OUYTO2ygckbiF0m6smC1UWJ
 nHFqtYt2wi6NBXIlrUpjKH/Cb/uGJyLLeIoAFGjoQQDuUuoZDqrQtq4W2MxZfYjJIYrr
 kqUbZFc/irZmTASxKUuRITdTIS1cej9sOwzo+CyfoShDM0fc0+mId/tffK3u1mDKMdl1
 BSnQ==
X-Gm-Message-State: APuU4Z9vLviLFPo7AvabGUESBJvLFcFlSfKOdxx6GFpQmxCuG33JcWq6
 L/hfTutZLZ9OOTAJNUNaPSbX/UI5XihE0Z3CGfAwlxaEYat41KJVoeWF
X-Gm-Gg: AZFdTZciiWPrd4AaBVzNefOp08TjfBJj2xU0kZGFarSV+s5X+7th4ZESVpfrRQz6NKu
 qOD189g78GsVPTOKylIty1xAr1DjmUBeXZaboORWHaXQUbaQqwJYKZBDGzdLpdXZiQr6elV0Bpe
 nkFx4YuADM3NQmpogc5XJ3+AFobeMjB2uLPou7DWtD4Hqet/MYn9be8UiRg9pjoaMkdZAql+cq9
 mgiZoeXd6ujpTzOjudgKFt7LgDNs5f61LD2E5J2+xpL8Up4jQxEuVdc9amibsPI9q9n5JABKsz2
 0SflVQ44BjEUyEjHJXpCukOvtyfAfl2ephV7ibPx5NnZf/7nxx5g9+yzU1HJI/T9K4zH+Ow8Wav
 +7nHtINewrMzvI3G4sDUGUlKiaZD1J5X4gOlA9x85DLkdcr5oPa9kCj6/I84zkONGz4cuiKKKPA
 JrSVy+FSnSm6zrsNTGnM3U53EWtBdnU/dRkgQSu/CmGbMGsjGehXIevkgPNNuZHZ5STLwrz+JxT
 wUNJ7OhSuBuyVoNbbgW6LxFYMkvNVZZ02WCj+OWoLZakYT1RWMyiswgnx5OdoyWF6DxkvJEXyKb
 bNKN3F6vw6KUqmabjpI7TNEz91B/v4xsVrnYdQ==
X-Received: by 2002:a5d:5888:0:b0:48d:f488:f32a with SMTP id
 ffacd0b85a97d-4abb55183b4mr59688046f8f.56.1795982452212; 
 Sun, 29 Nov 2026 12:00:52 -0800 (PST)
Received: from [10.56.169.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b2050f1sm58801601f8f.38.2026.11.29.12.00.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 29 Nov 2026 12:00:50 -0800 (PST)
Message-ID: <9cd4ada9-00e1-4032-84a4-7ccd12b54f35@gmail.com>
Date: Sun, 29 Nov 2026 21:00:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND] drm/vkms: Keep composition enabled for concurrent
 users
To: Aditya Tipre <tipreaditya@gmail.com>, louis.chauvet@bootlin.com
Cc: dri-devel@lists.freedesktop.org, hamohammed.sa@gmail.com,
 simona@ffwll.ch, melissa.srw@gmail.com, corbet@lwn.net,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261025194727.89093-1-tipreaditya@gmail.com>
 <20261129184141.14809-1-tipreaditya@gmail.com>
Content-Language: en-US
From: Oarora Etimis <oaroraetimis@gmail.com>
In-Reply-To: <20261129184141.14809-1-tipreaditya@gmail.com>
Content-Type: text/plain; charset=UTF-8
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On 11/29/26 7:41 PM, Aditya Tipre wrote:
> From: atipre <tipreaditya@gmail.com>
> 
> CRC capture and writeback share composer_enabled. Cleaning up a writeback
> clears this flag even when CRC capture is still active. The composer then
> stops producing CRC samples while the CRC data file remains open. Cleanup
> of a prepared but uncommitted writeback can also disable composition for
> another user.
> 
> Replace the shared boolean with a user count protected by the output lock.
> Hold one vblank reference for the combined lifetime of all composer users,
> refunding redundant references when concurrent first users race. Track
> whether each writeback job acquired a composer reference so its cleanup
> only releases a reference it owns. Propagate CRC acquisition errors and
> signal a failed writeback's own fence before cleaning up the unqueued job.
> Read the user count under the output lock in the vblank callback and remove
> the resolved documentation TODO.
> 
> A local IGT kms_writeback@writeback-preserves-crc regression times out
> reading CRCs on the unmodified kernel and passes with this change on ARM64
> QEMU with one and two CPUs. All four existing applicable writeback subtests
> also pass; two unsupported XRGB2101010 subtests skip on both kernels.
> 
> Fixes: dbd9d80c1b2e ("drm/vkms: Add support for writeback")
> Signed-off-by: atipre <tipreaditya@gmail.com>
> ---
> Resending the October 25 submission; no changes to the code or commit
> message.
> 
> Retested on November 29 against mainline
> ca20d5a011d35fc25e328fe31ac47f7aae557c5a (7.4-rc4), using the
> posted IGT v4 series based on c9e2cc3119d9. Fresh baseline and patched
> ARM64 kernels used the same configuration, with lockdep and atomic-sleep
> checks enabled. With one and two CPUs in QEMU/HVF:
> - The standalone regression times out reading CRCs on baseline and passes
>   with the fix.
> - The full writeback suite reproduces the same distinction; all four
>   existing applicable subtests pass on both kernels. The two unsupported
>   XRGB2101010 subtests skip on both.
> - No kernel WARN, Oops, panic, or hung-task diagnostics were detected.
> 
> Both normal kernel builds and a focused W=1 VKMS build pass without
> compiler warnings. An initial full-tree W=1 attempt stopped on existing
> ARM64 syscall-table override-init diagnostics before applying the patch.
> 
> Original submission:
> https://lore.kernel.org/dri-devel/20261025194727.89093-1-tipreaditya@gmail.com/
> 
> The accompanying IGT regression is now available as v4:
> https://lore.kernel.org/dri-devel/20261129180700.89278-1-tipreaditya@gmail.com/
> 
> There is also an overlapping composer-user series:
> https://lore.kernel.org/dri-devel/20261119-composer-v4-0-5973fc9296ee@gmail.com/
> Please advise which implementation should move forward and how best to
> coordinate.
> 
>  Documentation/gpu/vkms.rst            |  5 ---
>  drivers/gpu/drm/vkms/vkms_composer.c  | 47 ++++++++++++++++++++++-----
>  drivers/gpu/drm/vkms/vkms_crtc.c      |  5 +--
>  drivers/gpu/drm/vkms/vkms_drv.h       |  9 ++---
>  drivers/gpu/drm/vkms/vkms_writeback.c | 21 ++++++++++--
>  5 files changed, 64 insertions(+), 23 deletions(-)
> 
> diff --git a/Documentation/gpu/vkms.rst b/Documentation/gpu/vkms.rst
> index 1e79e62a6bc4..fe7dc8def44a 100644
> --- a/Documentation/gpu/vkms.rst
> +++ b/Documentation/gpu/vkms.rst
> @@ -246,11 +246,6 @@ module through configfs. Use/Test-cases:
>  Writeback support
>  -----------------
>  
> -- The writeback and CRC capture operations share the use of composer_enabled
> -  boolean to ensure vblanks. Probably, when these operations work together,
> -  composer_enabled needs to refcounting the composer state to proper work.
> -  [Good to get started]
> -
>  - Add support for cloned writeback outputs and related test cases using a
>    cloned output in the IGT kms_writeback.
>  
> diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/vkms_composer.c
> index 0fc915a954ba..5860e86e66b6 100644
> --- a/drivers/gpu/drm/vkms/vkms_composer.c
> +++ b/drivers/gpu/drm/vkms/vkms_composer.c
> @@ -711,19 +711,44 @@ int vkms_verify_crc_source(struct drm_crtc *crtc, const char *src_name,
>  	return 0;
>  }
>  
> -void vkms_set_composer(struct vkms_output *out, bool enabled)
> +int vkms_composer_get(struct vkms_output *out)
>  {
> -	bool old_enabled;
> +	bool already_enabled;
> +	int ret;
>  
> -	if (enabled)
> -		drm_crtc_vblank_get(&out->crtc);
> +	spin_lock_irq(&out->lock);
> +	if (out->composer_users) {
> +		out->composer_users++;
> +		spin_unlock_irq(&out->lock);
> +		return 0;
> +	}
> +	spin_unlock_irq(&out->lock);
> +
> +	ret = drm_crtc_vblank_get(&out->crtc);
> +	if (ret)
> +		return ret;
>  
>  	spin_lock_irq(&out->lock);
> -	old_enabled = out->composer_enabled;
> -	out->composer_enabled = enabled;
> +	already_enabled = out->composer_users != 0;
> +	out->composer_users++;
>  	spin_unlock_irq(&out->lock);
>  
> -	if (old_enabled)
> +	/* Another user may have enabled composition while we got vblank. */
> +	if (already_enabled)
> +		drm_crtc_vblank_put(&out->crtc);
> +
> +	return 0;
> +}
> +
> +void vkms_composer_put(struct vkms_output *out)
> +{
> +	bool last_user;
> +
> +	spin_lock_irq(&out->lock);
> +	last_user = --out->composer_users == 0;
> +	spin_unlock_irq(&out->lock);
> +
> +	if (last_user)
>  		drm_crtc_vblank_put(&out->crtc);
>  }
>  
> @@ -734,8 +759,12 @@ int vkms_set_crc_source(struct drm_crtc *crtc, const char *src_name)
>  	int ret = 0;
>  
>  	ret = vkms_crc_parse_source(src_name, &enabled);
> +	if (ret)
> +		return ret;
>  
> -	vkms_set_composer(out, enabled);
> +	if (enabled)
> +		return vkms_composer_get(out);
>  
> -	return ret;
> +	vkms_composer_put(out);
> +	return 0;
>  }
> diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
> index fe17f49305a9..69ec6b14a864 100644
> --- a/drivers/gpu/drm/vkms/vkms_crtc.c
> +++ b/drivers/gpu/drm/vkms/vkms_crtc.c
> @@ -17,7 +17,7 @@ static bool vkms_crtc_handle_vblank_timeout(struct drm_crtc *crtc)
>  {
>  	struct vkms_output *output = drm_crtc_to_vkms_output(crtc);
>  	struct vkms_crtc_state *state;
> -	bool ret, fence_cookie;
> +	bool ret, fence_cookie, composer_enabled;
>  
>  	fence_cookie = dma_fence_begin_signalling();
>  
> @@ -27,9 +27,10 @@ static bool vkms_crtc_handle_vblank_timeout(struct drm_crtc *crtc)
>  		DRM_ERROR("vkms failure on handling vblank");
>  
>  	state = output->composer_state;
> +	composer_enabled = output->composer_users != 0;
>  	spin_unlock(&output->lock);
>  
> -	if (state && output->composer_enabled) {
> +	if (state && composer_enabled) {
>  		u64 frame = drm_crtc_accurate_vblank_count(crtc);
>  
>  		/* update frame_start only if a queued vkms_composer_worker()
> diff --git a/drivers/gpu/drm/vkms/vkms_drv.h b/drivers/gpu/drm/vkms/vkms_drv.h
> index 381483aa4fb0..4919d8036668 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.h
> +++ b/drivers/gpu/drm/vkms/vkms_drv.h
> @@ -89,6 +89,7 @@ struct vkms_writeback_job {
>  	struct iosys_map data[DRM_FORMAT_MAX_PLANES];
>  	struct vkms_frame_info wb_frame_info;
>  	pixel_write_t pixel_write;
> +	bool composer_ref;
>  };
>  
>  /**
> @@ -210,8 +211,7 @@ struct vkms_crtc_state {
>   *	       vblank timestamps
>   * @composer_workq: Ordered workqueue for @composer_state.composer_work.
>   * @lock: Lock used to protect concurrent access to the composer
> - * @composer_enabled: Protected by @lock, true when the VKMS composer is active (crc needed or
> - *		      writeback)
> + * @composer_users: Protected by @lock, number of CRC capture and writeback users
>   * @composer_state: Protected by @lock, current state of this VKMS output
>   * @composer_lock: Lock used internally to protect @composer_state members
>   */
> @@ -222,7 +222,7 @@ struct vkms_output {
>  	struct workqueue_struct *composer_workq;
>  	spinlock_t lock;
>  
> -	bool composer_enabled;
> +	unsigned int composer_users;
>  	struct vkms_crtc_state *composer_state;
>  
>  	spinlock_t composer_lock;
> @@ -317,7 +317,8 @@ int vkms_verify_crc_source(struct drm_crtc *crtc, const char *source_name,
>  
>  /* Composer Support */
>  void vkms_composer_worker(struct work_struct *work);
> -void vkms_set_composer(struct vkms_output *out, bool enabled);
> +int vkms_composer_get(struct vkms_output *out);
> +void vkms_composer_put(struct vkms_output *out);
>  void vkms_writeback_row(struct vkms_writeback_job *wb, const struct line_buffer *src_buffer, int y);
>  
>  /* Writeback */
> diff --git a/drivers/gpu/drm/vkms/vkms_writeback.c b/drivers/gpu/drm/vkms/vkms_writeback.c
> index ecf29a2c0c8e..584a71862aaf 100644
> --- a/drivers/gpu/drm/vkms/vkms_writeback.c
> +++ b/drivers/gpu/drm/vkms/vkms_writeback.c
> @@ -1,5 +1,6 @@
>  // SPDX-License-Identifier: GPL-2.0+
>  
> +#include <linux/dma-fence.h>
>  #include <linux/iosys-map.h>
>  
>  #include <drm/drm_atomic.h>
> @@ -118,7 +119,9 @@ static void vkms_wb_cleanup_job(struct drm_writeback_connector *connector,
>  
>  	drm_framebuffer_put(vkmsjob->wb_frame_info.fb);
>  
> -	vkms_set_composer(vkms_output, false);
> +	/* Prepared jobs can be cleaned up without ever being committed. */
> +	if (vkmsjob->composer_ref)
> +		vkms_composer_put(vkms_output);
>  	kfree(vkmsjob);
>  }
>  
> @@ -137,13 +140,25 @@ static void vkms_wb_atomic_commit(struct drm_connector *conn,
>  	struct vkms_writeback_job *active_wb;
>  	struct vkms_frame_info *wb_frame_info;
>  	u32 wb_format = fb->format->format;
> +	int ret;
>  
>  	if (!conn_state)
>  		return;
>  
> -	vkms_set_composer(output, true);
> -
>  	active_wb = conn_state->writeback_job->priv;
> +	ret = vkms_composer_get(output);
> +	if (ret) {
> +		struct drm_writeback_job *job = conn_state->writeback_job;
> +
> +		conn_state->writeback_job = NULL;
> +		if (job->out_fence) {
> +			dma_fence_set_error(job->out_fence, ret);
> +			dma_fence_signal(job->out_fence);
> +		}
> +		drm_writeback_cleanup_job(job);
> +		return;
> +	}
> +	active_wb->composer_ref = true;
>  	wb_frame_info = &active_wb->wb_frame_info;
>  
>  	spin_lock_irq(&output->composer_lock);

vkms_wb_atomic_commit() is a void hook with no failure channel.
drm_crtc_vblank_get() can fail only if vblank is unsupported, the pipe
index is invalid, vblank is off while its refcount is non-zero, or the
CRTC's enable_vblank callback fails. VKMS initializes vblank at probe,
passes the CRTC's own index, wires enable_vblank to
drm_crtc_vblank_helper_enable_vblank_timer (which always returns 0), and
drm_atomic_connector_check() rejects a writeback job on an inactive
CRTC; none of those conditions is reachable in vkms_wb_atomic_commit().
vkms_composer_get() therefore always succeeds at that call site, and the
dma_fence_set_error()/signal()/cleanup path is unreachable there.
