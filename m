Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E8B606A339
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 14:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ls5+HaHx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C03A410E01F;
	Sun, 20 Dec 2026 14:33:34 +0000 (UTC)
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com
 [74.125.224.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2DA610E0EF
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 14:33:28 +0000 (UTC)
Received: by mail-yx1-f45.google.com with SMTP id
 956f58d0204a3-681e52d248bso430394d50.2
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 06:33:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797777207; cv=none;
 d=google.com; s=arc-20260327;
 b=BHY68um5w3jKcNaSSIPomCeuJnYVJKyeIV2TvDiMoQb1yFyxC7ARmmGZw0n6WMQyPR
 yHG9PxSdnO+YwVHragrOAAl9aLG7XQ1N1ZY+Lzv22TU+1H8aVaVof5AmtOVm9oSdBuWi
 eO7/lFnxlBnwU+MGuzPwTQbmfEKna/SxISJyIMGNhnE0zNcJQEj2y6LsYlQ26aUeW0ws
 50XG5YfmPtRtccNf7b0qlG5jhY/ALClyQhJ4KoJIl4lzEpfv/RpRGKiZxPZSVpDF6o0Z
 t8bXU9Z1hpvc0OZKwJOq7uCNzD/+zDgrHSE1+2wL97GMgzTn8PATpumrheR3j/+AkbJZ
 1BPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=xAjzrJgMjUI5TF6dHeR9O5Jaf5cDA5HXDQACKhnpic0=;
 fh=86cX5ZDS0Z93fnUr3yIP1o1G+E4dJSj3TTbpKB2Ihng=;
 b=b/EEM/bJy+92dK7vTaBTKG4QL9F6Y7ZgvduhhFX8Uen+NQKn/ZNyZvX+JVUKFIWj4c
 y0BV28LkXgrTgnnDjT+Uq0JtI5mniydMG71e0LWHkAfCaILThD/X3vzDTv9W3bbFYGJ0
 uCgxmUpZ1bjZbNwiprowDRJp49blvtDICdcReVOgqrRiBH2nKzf6jSWgK88Ag2ZDJSFO
 b8DltAyVH2jKRDl6DXTpRKXMSIyAM3pKVUrneeA/ZXh0oNTokVN9LV6OMJvaiZrPsj+H
 iJmO5ecuUmqmAs0pRltfMNt8GciZMvmRvz8+xGpx5RdywGmJ3/GzWdtQwh2i2q4FSjHg
 ZhDQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797777207; x=1798382007; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xAjzrJgMjUI5TF6dHeR9O5Jaf5cDA5HXDQACKhnpic0=;
 b=Ls5+HaHxsk8vIU0h+fWVydHKstt1yAnRlieG69N/wmtZJMiFWKJr4fghS+o1oB56+U
 aernpxcURm8z3H0J1QIaBC9bTT9scytYaAp9DPKbNeFtfYy4f1eAXWBtGQU4YAy2JdJQ
 KMMBQeji6Hn+DWGbvEtXJvT2ZhYJmexH4HyJBuVOTg9AQKoYK/OtG+tcRmErVx2JJCC5
 n+WsAGWCcNxFOzoiF/vK0xrKj6SkHUAtjzAEL9WhwWTmJFVFe4TMz0izvYd8xyvKJsMa
 tHkRbYzTs47Y4vfkcQmEh2uMdI5MS/3Nu4jY6ytVeQawYW4JsbdiCzrEyriJh4KBvU9a
 /eTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797777207; x=1798382007;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=xAjzrJgMjUI5TF6dHeR9O5Jaf5cDA5HXDQACKhnpic0=;
 b=poyHJwlFoKr/x466/Mss6BphN3JDvQEnXutSqb40pnlGHso55sTYdlcSpYZzW4MsQv
 EDtfCNyx7/Ajech9ilwmHBzSuoaL4A4feMdjTmogyTps7w4XjAYENYvLN89b5Ov9i1WY
 P64khff1wTaEUw786t7WW6ZzQnp6+m3QjxeLSRycUpPTBnEcwJ9lC79wV9snR9ww3MT5
 J/L/XVBRp/EMVVMt2tBGpHCFN9NgkejLuYhbV28g0Y+5c9Aa0nI3GrCfkFBriwXeqYnm
 KRzgKBTQBUwkJXqkU30re22Pc/E6G+1iFkgAKY90FHKskiezY31LqPmltazIPPRIpZPH
 gcXw==
X-Forwarded-Encrypted: i=1;
 AL+hErFaR075c4kMeut3NytMIioPV1l5Jx+zOgLXIF1WJR1VqdTWxthQbJPT8xdFz0nUxIqP1Kv67aAhI3Q=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGk6W420kbX3e+mncRRlgMPxcTc4OvXwYyoLZoeK7tLxfTOPe5Q
 VFJqvfioj5FZbDqN7zSw971259sq/m8Ir0sD7zzYY51i+G3HCZS7/XjG6vFoDtRqQHVSpaZ9Z0r
 zGO7nffng1HsUq1sk46XYtf3IcCBN/Zo=
X-Gm-Gg: AZFdTZdoWq+zY/mg0e4CmQ5fl6p/mjlivjwlLCP1jV+q/xOC7vYu1EU8VqzTdc9zHZ5
 /QqF5t6Ai2dT8p5V+CVm82i5h3qgbnPGqVq16FJY8SHCf69W9qAgjE59909fiHFzvili+Cvgau3
 HyumnZCCIcS/LVMIc+CpUvAHgDnRpSXhmfyjGBHKkKHDoqsjX0sdTbDAO0XYCPX1EeHC+QQxSo8
 lbqfkWS4hC1OquTFOvuW2p+JRHARYwWq7fCP0ppPuqbaBtIQFyFL6ViIaD/7GvLQhxnErSDh1LH
 0utlfnHXth3ngeWs994W1BelpaRv5ysWZJF2vbPvOvh9zVN0lpS+Nd3JSTZPsdwq9MK59ME/jZ1
 iv65MDntezU2zZdItwWYuaMRpaAM8WNL2mGZ9IGsY6IBedTkQzsbZjXT4K5Fh
X-Received: by 2002:a05:690e:13c7:b0:681:d666:b1cc with SMTP id
 956f58d0204a3-681d9ee7926mr1100758d50.108.1797777207398; Sun, 20 Dec 2026
 06:33:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-img-pm-autosuspend-v4-1-dfc0874198e5@linux.spacemit.com>
In-Reply-To: <20261203-img-pm-autosuspend-v4-1-dfc0874198e5@linux.spacemit.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 20 Dec 2026 23:33:16 +0900
X-Gm-Features: Aa3M54o1QoKt3hEPP3sU2-bUr5Vpw03VC8Za_idAXsiuokjN86C5bruyt14CNXY
Message-ID: <CAKbEznvSGVet-2BCEsZXC_wKGbcJeNBQu0mmwLXfONzyVYDVTw@mail.gmail.com>
Subject: Re: [PATCH v4] drm/imagination: re-check firmware idle state before
 runtime suspend
To: Baihui Liang <liangbaihui@linux.spacemit.com>
Cc: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, Brajesh.Gupta@imgtec.com
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

> @@ -1469,19 +1470,38 @@ static void pvr_remove(struct platform_device *plat_dev)
>         struct drm_device *drm_dev = platform_get_drvdata(plat_dev);
>         struct pvr_device *pvr_dev = to_pvr_device(drm_dev);
>
> +       pm_runtime_disable(drm_dev->dev);
> +
>         WARN_ON(!xa_empty(&pvr_dev->job_ids));
>         WARN_ON(!xa_empty(&pvr_dev->free_list_ids));
>
> -       xa_destroy(&pvr_dev->job_ids);
> -       xa_destroy(&pvr_dev->free_list_ids);
> +       /*
> +        * Power the device off before teardown. If this fails the IRQ may remain
> +        * enabled and its handler can still process firmware commands and look
> +        * up free-list IDs, so the ID arrays must outlive pvr_device_fini(),
> +        * which releases the IRQ.
> +        */
> +       if (!pm_runtime_status_suspended(drm_dev->dev)) {
> +               int err = pvr_power_device_off(pvr_dev);
> +
> +               if (!err)
> +                       pm_runtime_set_suspended(drm_dev->dev);
> +               else
> +                       drm_err(drm_dev, "Failed to power the device off (%d)\n", err);
> +       }
>
> -       pm_runtime_suspend(drm_dev->dev);
>         pvr_device_fini(pvr_dev);
>         drm_dev_unplug(drm_dev);
>         pvr_watchdog_fini(pvr_dev);
>         pvr_queue_device_fini(pvr_dev);
>         pvr_context_device_fini(pvr_dev);
>         pvr_power_domains_fini(pvr_dev);
> +
> +       /* The IRQ is gone now, so the handlers can no longer look these up. */
> +       xa_destroy(&pvr_dev->job_ids);
> +       xa_destroy(&pvr_dev->free_list_ids);
> +
> +       pm_runtime_enable(drm_dev->dev);
>  }

Looking at it again, pvr_remove() seems to have been wrong from the
start. It should stop all users first, then power off, then release
resources: resources are still used while stopping users and powering
off, and the HW must not be in use when it's powered off. sashiko's
High seems to point at the same thing.

Currently the power-off comes first. As sashiko mentioned, the IRQ
thread and the watchdog should probably be stopped before it. For the
watchdog, I think moving pvr_watchdog_fini() before the power-off
would do. Does that sound right? I'm not sure about the rest.


> +pvr_power_device_off(struct pvr_device *pvr_dev)
>  {
> -       struct platform_device *plat_dev = to_platform_device(dev);
> -       struct drm_device *drm_dev = platform_get_drvdata(plat_dev);
> -       struct pvr_device *pvr_dev = to_pvr_device(drm_dev);
> -       int err = 0;
> +       struct drm_device *drm_dev = from_pvr_device(pvr_dev);
> +       int err;
>         int idx;
>
>         if (!drm_dev_enter(drm_dev, &idx))
> @@ -381,17 +383,38 @@ pvr_power_device_suspend(struct device *dev)
>         if (READ_ONCE(pvr_dev->fw_dev.initialised)) {
>                 err = pvr_power_fw_disable(pvr_dev, false, true);
>                 if (err)
> -                       goto err_drm_dev_exit;
> +                       goto out;
>         }
>
>         err = pvr_dev->device_data->pwr_ops->power_off(pvr_dev);
>
> -err_drm_dev_exit:
> +out:
>         drm_dev_exit(idx);
>
>         return err;
>  }

As far as I understand, drm_dev_register/unplug() expose the device
to userspace and pair with probe/remove. drm_dev_enter/exit() seem to
be the guard used within that window, by paths like ioctls and
runtime PM callbacks.

pvr_remove() does the unplug itself, so it has no reason to take that
guard. So how about keeping pvr_power_device_off() as a plain HW power-off
without enter/exit?

> +int
> +pvr_power_device_suspend(struct device *dev)
> +{
> +       struct platform_device *plat_dev = to_platform_device(dev);
> +       struct drm_device *drm_dev = platform_get_drvdata(plat_dev);
> +       struct pvr_device *pvr_dev = to_pvr_device(drm_dev);
> +
> +       if (!pvr_power_is_idle(pvr_dev)) {
> +               /*
> +                * The firmware has not drained the GPU yet. Refresh last_busy so
> +                * the PM core reschedules the autosuspend and retries this callback
> +                * until the firmware becomes idle.
> +                */
> +               pm_runtime_mark_last_busy(dev);
> +
> +               return -EBUSY;
> +       }
> +
> +       return pvr_power_device_off(pvr_dev);
> +}

The enter/exit pair could stay here as in v3. That would also put the
idle check inside the guard and resolve sashiko's Medium?


-- 
Thanks,
Gyeyoung
