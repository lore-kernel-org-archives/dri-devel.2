Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E27606A697
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LGw2bLwS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96874113A1D;
	Fri, 18 Dec 2026 19:19:06 +0000 (UTC)
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com
 [209.85.160.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C221C113A23
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:18:56 +0000 (UTC)
Received: by mail-qt1-f178.google.com with SMTP id
 d75a77b69052e-5365f9a04c5so27065801cf.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:18:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621536; cv=none;
 d=google.com; s=arc-20260327;
 b=LoMYLdMk/iNnPyhucsKJPktkgxI9uJiHBd1qRadFOvwQBG3WnGjkOGLWzI1HSs93ac
 GUl4mmZSN9ECPnfJITKoUMvkk4kPHHXdbZlCfgZ6GxJtrPUR+IZoNMX+6iGDuNQbEQ1k
 p/VG9YYkOdutFya6fkXd1xq19ySbEQA2Q2cKHE3w0Q7VuYILs2biGlvNsFObwHENypEI
 ZTOjgyPLpdr6xwM6XjiwKLt5Btq6rEJiKVRVteGfRudm6k7l2KrHxaeeYM9AeGL4OJc4
 ClqAx8+qMtHicPhR36EBPWarmT2G/s9HjbYS+uZpDP6Igr0gN4lnH143YlYaYGMNPyFJ
 Kq4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=F9WyJqiHTBFYghRPH82RDowBpnK8VyNb3NsF8MpEBDw=;
 fh=5uFftKGLlR/Vjn4Cb3Spe0zvk6v4w6ayV0yJfRSsGyk=;
 b=MLtxPAKopj6bMcm22ioFp7HQ9S5BR85ajO1ObCQoAVEOnP+Yj4ccbJ+GneXo3rkI4E
 poQU1YsLOJhoQ7ypo02ptr0AS1IIAZ0auAGt3Zq83MskYyt9AwpkfGu2gi50HQZoT2K/
 2AQdk6sLLuVYtZ/smE4wqEl30WRBDZHM/y0JQws5XvnT3qnYLOTNXJsvxSt8awSuoM4l
 pvrw+u4gd80cvt406gBMv50Tick3dPX8YVzaDjLs9YQEcjoYbwez6BeZtggCPg0Iry0x
 G3eSz+UKYSmVTLU0shD4VdmtYyFyTEVux4wZZhSb/Qmv2e5oADbRjNm4+l7qr31WVcH+
 bClw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621536; x=1798226336;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=F9WyJqiHTBFYghRPH82RDowBpnK8VyNb3NsF8MpEBDw=;
 b=LGw2bLwSBDu4MkgMnS/QoGIqvCQOVRe3jvl5D89U56YhXRfW7XA9+whmdrfeOVxiNe
 ZG4kq06drwV/naRqu9dneA3m2FCn3mMPw9n5Bwp0365vOnZdXXWsMTOoBqslZodogED9
 mNGDWQhgF27pmUXweWlAKMCGyX+Rcm1L8s1uK1VelOvQIdxPaAI0F9XjFuHPwSAGXXkf
 Vu3vVeXagU9K4U0Ig0jzTvdlAHYSlRnjZL2qsGBwthPqjtFcVfTucWdcRIM1eRhwOyk7
 qY9uC4WoqynmVHtrg8u6i9DEkW4PQ3BPi2bMRfO9YEpCDrXTX5N51KTOmg/jYVGYLQ4t
 B5VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621536; x=1798226336;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=F9WyJqiHTBFYghRPH82RDowBpnK8VyNb3NsF8MpEBDw=;
 b=tTxACzqEnmDj4y00+8JSL9YFfbMEDs0m52p2/AwckcVPjFfnbCbzYMa7GwIf3a/4F4
 7jAsDji53P+ootaGCtY8TjH9hPOlv4CJcW/33xSA6SjoDzWjRKJzf6gW2qbRJ4Zpduh+
 UKvDP84ikV4RsXTrYew+Iv1Mz9WAGGWcBJxmPjZpwtZluQp+jJZOByaY6jwWEyxlvj4Y
 lONTVZNKz3PQWuCh/W/Mj1hUPH17Xds+4420tIPEAlffvXSFBoD5RBqnDFeTuGtsbXfw
 HgdLm777IEADnW/dagg00OMjTcCBiZMMy2/j+TWxh0xBm/H+TmZ2k1OsOvxK3It7ESzw
 nWsw==
X-Forwarded-Encrypted: i=1;
 AL+hErF9vEZlDFO6Z1HwXBu2dMBkbSC/1OAW1AcezJhYdZc695VnEywKKt6rNpr5Ip9CDwENa9Bp492u8zk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF2ogcEV2VDIkbQFalRLso+J7AFT5wQECw0qYAOD7P28dUDShuj
 4l83LCxJfELuGQ0PrJYdfdoFyJixm2gtR5F2cJ0RePZKjArzNeyJs9N24kNIS7FKYteIYaHbfhH
 2kwPoYumHtRIUJmkQW2dwrPROTrXO7h1ij37skigy
X-Gm-Gg: AZFdTZd8Kq1kXhajgMT7dybmlzIXS44+41RgrWTde/lEwjes+rAt/IWie+bDOvosibS
 Nfkf3hlIDLaI7C9L9eIUWP3Jd2afyQdhytdqPYu60uu1oOfROKDAhyQWBcR3mTQfQo3TnDemJ5P
 k41d/3757BiQFtAr/B2ewBjTZaFTL13MQ57YV7rlnzo5bmf3R9LGoc/mjElTFDkbdHDI+l2Obd7
 yuksSoCvhWMr0j6DkWKaKXA9KRviSo6EELu/HGzmdYjn2NCZawR+ALIal0eCQ2RFy1pdZvCx5/R
 4RZq2GO36409Evm2QdicUYfNa50V+ExItf/grxcRbuRxHJJ/HNS4tkgFkXeEMRBGlypAar7bD6T
 6Bfq8PtnxMvMCXx2ccRKQRV5VlcAn6zOjFGL/8wJc2ogVp3eUEQhoMkksE3RxF2ce2heeKjOe98
 cn09xmEXjyFw==
X-Received: by 2002:ac8:5c8f:0:b0:55d:30e6:8d8e with SMTP id
 d75a77b69052e-56050b36620mr107540091cf.62.1797621535025; Fri, 18 Dec 2026
 11:18:55 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:54 -0800
In-Reply-To: <20261218-vkms-all-config-v8-41-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-41-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:18:54 -0800
X-Gm-Features: Aa3M54roQLS5nVMuChopT2bwuMwH4GlKqazdzA0Kf82TEV1sQEZNjNcCE5JPSGo
Message-ID: <CAC0gqY6a6kJHaLjE6b=78j6gpvzLJv-aED1YT3=C5k2-TYd2Yw@mail.gmail.com>
Subject: Re: [PATCH v8 41/42] drm/vkms: Add connector parent configuration in
 vkms_config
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

On Fri, Dec 18, 2026 at 19:28:30 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +					scoped_guard(mutex, &dev->mode_config.mutex)
> +						ret = drm_connector_attach_encoder(
> +							&connector_cfg->connector->base,
> +							possible_encoder->encoder);

1. Even before the device is registered, lockdep tracks lock-class order
   globally: taking `dev->mode_config.mutex` here inside `config->lock`
   registers `config->lock -> mode_config.mutex`, and `drm_client_setup()`
   immediately probes fbdev taking `mode_config.mutex -> config->lock`, so
   `modprobe vkms` will trip lockdep's circular locking detector. Dropping
   `mode_config.mutex` here during pre-registration `vkms_output_init()`
   (just as before) avoids that edge.

>  	ret = drmm_add_action_or_reset(dev, vkms_connector_static_cfg_release,
>  				       connector);
> +	if (ret) {
> +		/* The release action was not registered: drop the kref here */
> +		connector->cfg = NULL;
> +		vkms_config_connector_put(connector_cfg);
>  		return ERR_PTR(ret);
> +	}

2. When `drmm_add_action_or_reset()` fails, it runs
   `vkms_connector_static_cfg_release()` right away. That callback takes
   `config->lock` (which `vkms_output_init()` already holds, causing a
   self-deadlock) and drops `connector->cfg`'s kref, so the `if (ret)`
   branch also puts `connector_cfg` a second time.
3. Also in `vkms_connector_static_cfg_release()`, unconditionally setting
   `connector->cfg->connector = NULL` can clobber a newer device's
   `connector_cfg->connector` if an old `/dev/dri/cardN` fd stayed open
   across a `1 -> 0 -> 1` toggle and closes later (silently breaking MST
   `PATH` for children of that static root). Checking `if
   (connector->cfg->connector == connector)` and clearing all
   `connector_cfg->connector` pointers in `__vkms_destroy()` fixes both
   (or under the snapshot model, `cfg->connector` goes away).
4. `vkms_output.c` checks raw `connector_cfg->enabled` for static
   connectors while `valid_connector_parents()` checks `(!dynamic ||
   enabled)`; if a static root had `enabled=0`, its MST children pass
   validation with an unset `PATH`.
5. `valid_connector_parents()` allows nesting deeper than 16 connectors,
   then `vkms_connector_build_path_property()` stops at `port_ids[16]`,
   logs `"possible loop"`, and leaves `PATH` empty; enforce the same depth
   cap in `valid_connector_parents()`.

Minor cleanups:
- Check `connector_cfg->config != parent->config` in
  `vkms_config_connector_attach_parent()`.
- In `vkms_config_connector_release()`, drop `parent` before dropping
  `connector_cfg->config`.
- Include `port_id` and `parent` in `vkms_config_show()`.
- Use `%u` instead of `%d` for `root_connector->base.base.id` (`u32`), and
  check the return value of `drm_connector_set_path_property()`.

Thanks,
Mark
