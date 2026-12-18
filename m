Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369B7606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kPeroEqr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D373113A23;
	Fri, 18 Dec 2026 19:19:08 +0000 (UTC)
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com
 [209.85.160.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46450113A23
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:18:50 +0000 (UTC)
Received: by mail-qt1-f178.google.com with SMTP id
 d75a77b69052e-5365d26ccbdso26708321cf.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:18:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621529; cv=none;
 d=google.com; s=arc-20260327;
 b=sqnrDBZ3Y8MkDnXVrGmsDnUVAKfP5oBVmRKfOyI6gxZIG8jrRND3YQrrjh+5cn1wIQ
 ucB7KaarA2nDPWAqY/ovhNXhzk78KArkGe41A9aPZ+YMT28IS9jM4zHiO/OxPoFh2EpF
 DPR7jYpbu49PPt/+xH90FFNnMCnSLrZjPv1U05JiNCYzp8tVz78+gXN1/megb8We+lkw
 M9MlIOXO96sweLB4TJV599Jt/uj18Trrl6LACqgUCcmBktheqVfYCtbYqYoKVNgS4eWC
 P+XU8Dwn6+67EYNPEH2IWr5O0CF/r1bxgDWuHINg+/dVqAMDof1ABxOt44VPfGTeY5Ef
 DexQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=kqAbs1XgQqd4nAmvSFcbgJPkCgvAjXq6UIhU+p1Yf7U=;
 fh=R04op3vz4UtzKKPXHCU99/NCctPDXBU50a8QNj/nQxE=;
 b=RWMBpg3Lql7/QxfXrm3xI0jcIOLuCf4vOqF2KAmDTc2Jo46mX6RFnuv1PDrvf6Q7v1
 fGMZ/14YYSLt39ceRi0ZOIBE/mufL9UteyppCVfF78FVpCg1YCEQ+Bx9Qni5BhWU73Ay
 AnCXW7QDbEWzmO+xeORm1szYunSguG2rUH8Q7BsJMtiwIGEfb9keVB39rxqvsYVV5/4f
 7jXYxFwbn2QHbREsFpIQz8xVyV+umPBErfQMZtimu19c9qsaNLDrsxQF9NgDOmZ+SAuS
 tAuTiS2J4ftEYhbjk4Czb47nIqt1MLPFVZP2Sy6P+hUdYzdsbEpvTFFzURTKBZbGfbhL
 wwcA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621529; x=1798226329;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kqAbs1XgQqd4nAmvSFcbgJPkCgvAjXq6UIhU+p1Yf7U=;
 b=kPeroEqr7sDPS5NcIW+IDrovTihBXwYOiBQOZIOYJML5UW/CEWSsGy4u18OLublMe+
 jSpXV7xAeGF64uci9iCrzyEKCErturB/41/nCPgq10ec5dR5XxjSJg7VjHXCQSOeDcBC
 bzOC8M1cB5CmSwZxp/nHSdVH9EypN9iqzTm3T1OPZQ0JNRrCnmQ5UVX77wxoqkSLRBBQ
 7J1km1HvDdPpLfFEuhobxiARJ9NOgyHu8c9JAm53W8EncTanCX01azfMpAVuOHShuMA+
 2da9nkrEZEusuCp5SLuAmrzIM7I6IQwNFq/+XQ5frHXx3RtyACjOszsuk9WmD/Iflc2e
 Yvgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621529; x=1798226329;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=kqAbs1XgQqd4nAmvSFcbgJPkCgvAjXq6UIhU+p1Yf7U=;
 b=i5dqNb3QywRuvAe/gBI9CJECxka6C2jKLod1HBL+SghyQo8aV1eDZkoIhSlVlYiAkb
 dCLBOYhfKRWewJgfDpPIrDhK9NYBOjdh+FtA13pHNlm9hPyIbWdy7jquDWZXLBkOs74B
 nqls9L615zWhQcucMkRQS09iBzg7Vlg8MFbdsQR9WUeE/1Wo8DUzlJioKM3fvshIKou+
 wVSlSfhciBkuZJu8dJZDrf6afdtRjHeEX2wHgdr457MK6Qis0jhcclP613C23LKG+7ji
 dwGxV6qkWUPfhArE//eTHWqYFzHhvOPvhVteIPPk/LPxSorTvFunzw7urWC1L9CPO3+s
 FINQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHDs77uLzS8Pi1k8poRoqo9lxAxcR7NmrnpEoz3RRJBnAKgzCgTJpqdW5ZLvr8Chn8Fs3hh7+sUxfE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFTSmJ50R8o/xKAEKCvOtev0N3hAvQlSs7TOKR6C9KgRy6THUvy
 Dpg/UeEhyRCVPxrA/D37zPl8M5BEbk3NI6RKfm0T6l7sVDZb91/w7BYQg58QFa9p+yeetFqehXi
 KkWM8QJ70qVv4eIClVzdcYyJ3umvCTB7HDhOpMX7k
X-Gm-Gg: AZFdTZf24SGz4vrwkQJBayTOgISqaY1AdvCcdU6xPIkQENws4kPG9yN36tOoeRsrAnk
 H9JK1OpT+3mGXCdUbMInKqGpEjEaSjJ3EU4AVd7voEsENpLhSMJgPMdfKzd/p95fL7YHW7zhjFA
 uUxlWBPUb6zzawmjyeIQiNVQB33pO2Ijm3X9MVnPqQEkIkgQ69wRy3M7q+Ovq8/OCyi8lpjEb3Q
 lFvwwp+onHViAkD3u121d3oB5YxPzq84nSCQ/ia+ZSMF25BP/QKe23QFhTBsAJGTveXhBEJboSP
 TUuMVHHLUutfw52jN2F9BJ3YlzzB05hu3mlvLbiZiNlTOGi3oXfh6rIsLOfEJZVfQjerb/y6Wnw
 NVgfmgL5kabt3Oxtl9n4g0z/p0virfzfcAsWvCbSVf32+U1ZN3SanD5xy93/YOXnxctyk6wlLCQ
 dik+OiXzWk9FI=
X-Received: by 2002:a05:622a:34f:b0:55f:4ae0:e06d with SMTP id
 d75a77b69052e-56050a51608mr104998221cf.53.1797621528408; Fri, 18 Dec 2026
 11:18:48 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:47 -0800
In-Reply-To: <20261218-vkms-all-config-v8-39-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-39-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:18:47 -0800
X-Gm-Features: Aa3M54oZWyxpDeyb4Q61oRxSR7ZVHB2wUEDVVoECuS3wtJWHzAAtUhf6kYA_0s4
Message-ID: <CAC0gqY41SBrzUXRsecdK90skeL2tj6ZnJ4XfEjHasF+tAmY0QQ@mail.gmail.com>
Subject: Re: [PATCH v8 39/42] drm/vkms: Allow to hot-add connectors
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>,
 =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>,
 Nick Desaulniers <ndesaulniers@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>, 
 sebastian.wick@redhat.com, victoria@system76.com, 
 thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Louis,

On Fri, Dec 18, 2026 at 19:28:28 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	scoped_guard(mutex, &connector->base.dev->mode_config.mutex)
> +		ret = drm_connector_dynamic_register(&connector->base);

There are several locking and lifecycle issues here:

1. Holding `mode_config.mutex` around `drm_connector_dynamic_register()`
   creates a 3-lock cycle with `connector->mutex` and sysfs/kernfs:
   `vkms_connector_hot_add()` takes `mode_config.mutex -> connector->mutex
   -> sysfs`, `drm_connector_unregister()` takes `connector->mutex ->
   kernfs_drain`, and DRM sysfs `modes_show()`/`status_store()` take
   `kernfs -> mode_config.mutex`. Since `drm_connector_dynamic_init()` does
   not expose the connector in `connector_list` or the mode-object IDR until
   `drm_connector_dynamic_register()`, dropping the `mode_config.mutex`
   guard around registration is safe and avoids the cycle.
2. `vkms_output_init()` holds `config->lock` while calling
   `vkms_connector_hot_add()`, which takes `mode_config.mutex`. That
   inverts the `mode_config.mutex -> config->lock` order taken in
   `detect()`, `get_modes()`, and `vkms_connector_hot_remove()`. Snapshot
   or collect dynamic connectors under `config->lock`, release it, and then
   call `vkms_connector_hot_add()`.
3. `vkms_connector_hot_remove()` does not call
   `drm_kms_helper_hotplug_event(dev)`. When a compositor holds an active
   atomic state referencing the connector, `drm_connector_put()` will not
   drop the refcount to 0, so `drm_connector_cleanup()` never emits a
   hotplug uevent and userspace never tears down the dead connector
   (compare `drm_dp_delayed_destroy_work()`). Also worth calling
   `drm_kms_helper_hotplug_event()` after `vkms_connector_hot_add()` so
   DRM clients like fbdev get notified.
4. `vkms_connector_dynamic_destroy()` frees `vkms_connector` without
   clearing `vkms_connector->cfg->connector = NULL`. Toggling device
   `enabled` 1 -> 0 -> 1 leaves a stale `cfg->connector` pointer (which
   becomes a UAF in patch 41's `vkms_connector_update_path_properties()`).
5. Per patch 38, please drop `vkms_connector_hot_attach_encoder()` and
   `vkms_connector_hot_detach_encoder()` (note also that the hunk in
   `vkms_configfs.c` here calls `hot_detach_encoder()` while holding
   `config->lock`, breaking bisection until patch 40).

Nit: lines 147-153 of `vkms_connector.c` in this diff accidentally
re-indent the `drm_connector_attach_colorspace_property()` error block.

Thanks,
Mark
