Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D9B606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q85xhKBI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 69276113A0B;
	Fri, 18 Dec 2026 19:16:44 +0000 (UTC)
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com
 [209.85.160.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 410A01139FA
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:16:25 +0000 (UTC)
Received: by mail-qt1-f171.google.com with SMTP id
 d75a77b69052e-5430f70c827so23588191cf.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:16:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621384; cv=none;
 d=google.com; s=arc-20260327;
 b=QlYli+gjHmh1mKFHwdwW3sG/Ow7GkwCwHGHhB84avtMaOD5UTgYOBdohMS96lkjxqn
 ls0/7ji6IFkJqFuKU9aXFQzmgVfdNHfGFIkyp8dESJN3+uPPOA7RUHOV/rQitPMkUINp
 ehJuO7bGbfS+ps7uP6Chr6jyg+nzf1Y8NF0Ns51abVDCi6OIFDxk5jmDNafBg6GpygXf
 NNqWR9M5YR6hITrCegwWKT+PPKawhpefWFu4ONcOXo8LMM9I8aFgoDjiuOWwDId2hbiI
 Fls9kw70ziuWOsEkd0m3pvDVd++HCr15CS9zqE1LQCDSAa8jeeelu8O6TWpGatjvCm0T
 EgAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=1gsASkdQs6AD7Jpa2mmscL3lXXRTMY6P66KaBEX7424=;
 fh=SuuV6qijeK7wUoGxhahtniUxajsVwQ1uFo3vnl76nCE=;
 b=KUIqY68t79bfplS88UxeHUQh6y76Dg46mWOzwB1CyWIjVFpGsQ+Nutl0LX3ZuK3iLC
 IYfoFGygQDyYz08EheFKUt4FBpJ7OfX0oBN7yVAkQqL1n05GtREtyazUrJxM+GakjjQN
 dXJRvLfbWrMcV1fGQN310/9/RvyP4uuksCvTIY/zxHzImogsgjBzYypzGsvFyo6n8b60
 MnYvbaScNaC+SqfVZRaGxnHk3EkNJOvooAriCzzsm9q0h509E7NQkJxg8uxis8ikgI5p
 EAZAbfkvlgPszgbb58mUS3X5cqrkytSOyk3Bxwea/2WAE8JnShxA7EHhXKhXEl66lTlm
 UbTw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621384; x=1798226184;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1gsASkdQs6AD7Jpa2mmscL3lXXRTMY6P66KaBEX7424=;
 b=Q85xhKBI/g6P3GOiZqtt48m7ytHMECyHvOJRggi4tiHmKIWc6Ao3hwh6feupctDPiu
 uZR8UfuARFnagaMg3oD59YPyPZuLcA1aL5Go5QK6AS0x8uXM+GUw1sf0gmyy9ezTtrSQ
 9LKcrcLi/QidxxdGR8Tc87sDhY92upSZU4N70SsrwL8zyk4/idShluDy8xWR9jBvnpOh
 efSyaPOiA7x882JrmCpCipnyb8w6annnVu/3hr1/Y9Ha+SOCWHemGqNk2+nUmFUy9KId
 U/f+pzCc4N6+u/MG53YcrwfBUtvMd4cTbMdbif6U9y6qWYFcYJCBid2DFqySIrvwvRVQ
 cHUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621384; x=1798226184;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=1gsASkdQs6AD7Jpa2mmscL3lXXRTMY6P66KaBEX7424=;
 b=R3wF3VXzoXzlAl8b4zxNDQwNeBE7vAQiD+tNKpPg7b1YAzRNZcmvX1Ysi6b/h1KSTa
 bGkkjqWOo3yoLX8eD2yLxBS1fpoeA9QqWPQTE3rzFytlDU1b6DPd83FfL11BcMdRv4nf
 wgw7LNfo17FiuRjphEtuYYew1XNfnTuLfrsWPxc/8fJ7zpa0HnYKxQT8gnSE6kdWHdBk
 int/x2WHwr0Qj+JZHo2PZ936ue2eJ17dE7IYxL6BAHkSsejN4OikkrNjp//mmVkHwl1W
 fkPnP+MntMMB6S/Px/KooQf6PRObF81ibce6EOtfjYOGWYNNUWVh7QQm1zzTK9wtu9aN
 /05A==
X-Forwarded-Encrypted: i=1;
 AL+hErFlRqpF8ML6deMNq2gfPiTImogRyDObfsLmDJvt0yTAxDYVh0gw/e3f9Mm381+q3EG8Hv3bQiL28UE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHsldFeB8yP/mBbTrodfncH8zm8dls03HVag3Ya8BVyslYF5Uj5
 rvcVwbCXYe/jOnoky5ypaK2kJnW/hjovUEyGs4wr8LQ9OvDzKWg6DIaAS8R5Hw4u5ATH0pUVYpO
 ohSoSqyxyNtWDRCzJkkmZ+gC3JRR1i8SgnF5nVikf
X-Gm-Gg: AZFdTZdz+Fk8PvyEUX19H3Xhb0pCJzuiZDPlWStaSZozH+mqhEv1j5V7flDkjC97LoX
 fr0tsfeakgwaUxldT1zXUr5qx0YVLTDSE2VwiPnJbRYj7iSutD5uyz77rTTaxprSL3qMmsvxd8x
 cR1wPjk+Ys3sYx/q82Tb4wNUnjR2kyE9gRdmL89a4QVRzz3r50YhkopP8yJRKiEYHRzOqykWipM
 +kZKNoP7oILDrfxGaij5c52GLEG8CTDuIm8ctQKxbu0uDVOT7KAqarExMO8Uf5ULb1/mK4mSfUq
 mUUCTDvh1JV5MoIggnDa77BYiBwYJCrsdNg7ltPVNwYXjTznIOyZS+9vc6AjjjnjshxMSClnvzz
 R5wvv4p08WhorXCoJTb9EHs6x0vD8JFTA5158ndUzdBEdW6tWWu33axoX8FAxlHXMHIORtZFfBk
 5Ms4qN+eCgMg==
X-Received: by 2002:a05:622b:287:10b0:55d:2d38:b08 with SMTP id
 d75a77b69052e-56050aba0e4mr81639701cf.29.1797621383481; Fri, 18 Dec 2026
 11:16:23 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:23 -0800
In-Reply-To: <20261218-vkms-all-config-v8-12-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-12-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:16:23 -0800
X-Gm-Features: Aa3M54p-kjk-chmryVYA79NGc9pJdwginbQ9AW9cYwYF6BApiQEud1BrbZjbdVY
Message-ID: <CAC0gqY6ptKahXtLr3E=-+qSWXBxUSfcUnjPWviDR1J2ZRL_JyQ@mail.gmail.com>
Subject: Re: [PATCH v8 12/42] drm/vkms: Reference-count vkms_config and
 vkms_config_connector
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

On Fri, Dec 18, 2026 at 19:28:01 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Fixes: e822da2d6a205b79429509e111415a0a04864c05 ("drm/vkms: Add dev_lock to protect creation/deletion of vkms devices")

As in patch 02, please drop this intra-series Fixes tag placed after
Signed-off-by.

> +	/* refcnt starts at 1: this reference is owned by config->connectors */
> +	kref_init(&connector_cfg->refcnt);
>
> +	vkms_config_get(config);
>  	list_add_tail_rcu(&connector_cfg->link, &config->connectors);

This vkms_config_get(config) contradicts the commit message ("A connector
does not take a reference on its configuration at creation time... would
create a cycle"). Because config->connectors owns each connector and each
connector pins config, vkms_config_release() never runs, leaking every
vkms_config and all of its objects (including the default device and every
ConfigFS device).

In addition, vkms_config_destroy_connector() takes a second
vkms_config_get(connector_cfg->config), while
vkms_config_connector_release() only drops one reference. Simply removing
the get here would then underflow config->refcnt when
vkms_config_release() runs with connectors still attached, so
vkms_config_connector_release() would need to put config only when
`connector_cfg->unlinked` is true.

> +	vkms_device->config = no_free_ptr(cfg);
> +	scoped_guard(mutex, &config->lock)
> +		config->dev = vkms_device;

If anything after this point in __vkms_create() jumps to `out_devres`,
no_free_ptr(cfg) already disarmed the __free guard, so that device
reference on config leaks.

Two smaller things:
- `if (!connector_cfg->unlinked)` in vkms_config_connector_release() uses
  `list_del_init()` on an RCU list instead of `list_del_rcu()`.
- `DEFINE_FREE(...);` has a trailing semicolon that fails checkpatch.

Note that switching to the snapshot-at-enable model from the cover letter
removes the need for vkms_config and vkms_config_connector refcounting
altogether.

Thanks,
Mark
