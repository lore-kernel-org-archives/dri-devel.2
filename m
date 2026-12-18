Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A951D606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fLUXaNdJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F2BC8113A22;
	Fri, 18 Dec 2026 19:19:07 +0000 (UTC)
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com
 [209.85.160.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F29BA113A1E
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:18:42 +0000 (UTC)
Received: by mail-qt1-f176.google.com with SMTP id
 d75a77b69052e-537548b811aso15647831cf.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:18:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621522; cv=none;
 d=google.com; s=arc-20260327;
 b=hThDkm92SDLJLUaiDxcyXeL368bt2QE16qwAkoBBWHpOXC1ACfKmjFoU7P4tM+CDm4
 ipngzKqBEThMNH5M+NW6FMoJxhCLRx/69dCWs6bOzUGLZRa9FeNSH+KNVxwGHG26L7LS
 z9tB9EgtjPLTxdPkcVAfokrB3peKdwuqBfyDnOBBMwvmBZIpOzEW1n3unTe95TyH2rMS
 xfyJ3DWuj/FfAclKhrR3FKSPtaJS3NXbo5XMRz9ACN39azWdj/WSFWYV471BnxamNJ1r
 0IF7GG7izv2kLjj48RyM4szEEQrEgE/Qi0eJTWe9pQWgKD3T6qeCD9Jzk0EyMlkvFPPP
 hOdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=aBON53LWO/6c3kpqVcTQyI4RjTH8MafVHk69RGxlBLw=;
 fh=Zu1YGjaE/GHFYH5+MDNOhiI7RxwHwlq3YLc0NLcqaEk=;
 b=HsNt/Ox17auEDBV1zb/HemfqOcCGo2fWBSgyJ0+70Soz+tgN8WAIJVv+mCMPbyx2QU
 HCVmON7un+krVHLuwydz3GWtV3/PVbFzh5glpwyXR4emdYWpW7nfuURKVKyIHbZiAAVI
 4j35IRAnmge5gyOSUm1hM9An3ZhuU0YSKYjQ64eWlQxd681L+EIdEQci9LnpjamjU8jS
 pXQwTnJDC09c6nH8YO0dRI1A2xW+9Qzcl/U9gsO9MinQrUXw9nLWc9zDpAzbzdGGRoLO
 YFv7SHrQ7Swfur4HwPXh//G6dBprLS/13Z0tz+G3U1PmVDCwczbhOIeTCdEKCRrVSks8
 v2aw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621522; x=1798226322;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=aBON53LWO/6c3kpqVcTQyI4RjTH8MafVHk69RGxlBLw=;
 b=fLUXaNdJpVB4cAZUOWT0HdROvmdHlb6EQlymre9eJ69q73va5QAFmBv2yVGdqJUkX4
 AI4aXxc8LD60ftBdGJzzLn5gwCZ3So3raGNVKhc6JFNIpdlB7yc9jq42YsZIuNPa+jR1
 ipWKZDR2VitLICHymj1AcRPdwyPhbA4tLAV6pLUhNi2jLqKx2aMhj5XEIrpoV8D/xCVQ
 QjNBsaJKiLfREEuu6Urbcm3ZKMk5EIHNw+f6+WqioNjtezaEefmNkX+IUUUJDt+tXOo0
 jKzdm5bx4562AUeT4QMZggWHnxMXDLuiyAjNlqN4VQwALDoD2lmPP2czOO9cBKj6Rc+o
 PkHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621522; x=1798226322;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=aBON53LWO/6c3kpqVcTQyI4RjTH8MafVHk69RGxlBLw=;
 b=AXTBcg6Bej9wHBCAMGj6g8r4ZAdKjEEViyAeohaAIS4C6s4PJGW1WsJKARxWWfpN24
 E4GO1R9hPNFzQo7Nmccsb3xCsQbyldUpTbQmcL7NJQmo7tfcpfSn7bdNqjvtatEnEUHg
 TXBcaDEUdtgu4QZtjY3k2JiZANj1LNVndZxdz5crbw38JPG7+GniZDvEhbtmhwuLQMaE
 aztZ2sGNZIaZ1m6xu3eYzAaEfJCVYtn2GOplBZbt4xvAS/qj+Ho+K8Y5QBFhS/lqdNMI
 B8dgLgSnP4qwBHjwtLffEPeoNOH7JXYRb9ycvILZrCZawoN3hxp93faq+pqZkEAmk/nf
 cK1A==
X-Forwarded-Encrypted: i=1;
 AL+hErHZSdjAccbQ2XH0LqlI0l/+xCwjQ0f+M8eHzuI4u1yctYBXVORItyjAsYnbpvb76z232KkP3AQpVRY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH+BA9a7yB6mwUgq+q0qMMtyXCMs7UXQklDZ0qwNqdKYc83zxjJ
 L/5OyN8NFRJqzouW99u8mj/eMM/inFcYp8nqLK5xRTcVJlr8Ja8Q7161JOFjftTzc6RqiPlme/B
 nXYHhEi1ik1vGEPf7urYqzvzMyojrdmGy8Xpy21KE
X-Gm-Gg: AZFdTZc2YKp8nnDJGMS5QKfDO/wWfVaL+Rpsp8fddLCqA/sAJPOPCTcpbU/RVU+l/r7
 SPoZrFzXdWp4Dbmm14jmBcI6JeYLSW8O4c9CtLHtbLeZOlo7SgAsY1A/VHZl+XAMeY0b6Bxb0zf
 N83P+IUR5IhmAZqpYEH6bBNZE9fvsBgLIiIjFhHk0+QmAjurrFI99pG8M0Kqq4jboFNIMo6zu7U
 iqHehRSjz1fvub8Dt9dhRIp8tbhTJdt9PECkVs+ydlGS3dq571nAw5DEPaq76YV8NTnkcjx2Ea3
 v5LEYf+j2QySu+F834P/GCZM5e9tEyfMXDTCacKDSb9hlClhC29ygHx2Uwglzw0BB+t35J/9ayC
 +9pLVAaHolca+3sJmVae93VtUNL3JJaZgjWanY5+C3dR//2yKw+3l6Bcxn5yXK4HpiPXFi0RWZI
 /ping7ndaXwA==
X-Received: by 2002:ac8:5e0a:0:b0:55e:b046:c6a9 with SMTP id
 d75a77b69052e-56050b270dfmr110280171cf.77.1797621520937; Fri, 18 Dec 2026
 11:18:40 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:39 -0800
In-Reply-To: <20261218-vkms-all-config-v8-37-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-37-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:18:39 -0800
X-Gm-Features: Aa3M54r4mp33SvQ_3F1AjxqFzFv06lK5FV2ww5FRH7obl3t4lZD_UuYPsMDzvJE
Message-ID: <CAC0gqY4UTu-8tnRA+T39RLC=qh-VPYVW8mdr=VHhdhnrDAgrNg@mail.gmail.com>
Subject: Re: [PATCH v8 37/42] drm/vkms: Store the enabled/disabled status for
 connector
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

On Fri, Dec 18, 2026 at 19:28:26 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +static inline bool
> +vkms_config_connector_is_enabled(const struct vkms_config_connector *connector_cfg)
> +{
> +	return connector_cfg->enabled;
> +}

Notice that patch 40 adds a separate `connector_is_enabled()` helper
returning `!dynamic || (dynamic && enabled)`, because static connectors are
supposed to always be enabled, while other callers still check raw
`connector_cfg->enabled` or `vkms_config_connector_is_enabled()`.

Defining `vkms_config_connector_is_enabled()` itself as
`!connector_cfg->dynamic || connector_cfg->enabled` (or forbidding
`enabled=0` when `!dynamic`) prevents those two meanings from drifting
apart in patches 40 and 41.

Thanks,
Mark
