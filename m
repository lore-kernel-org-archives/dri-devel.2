Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A586606A69B
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=etKsBaHx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C3AA4113A1E;
	Fri, 18 Dec 2026 19:19:07 +0000 (UTC)
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com
 [209.85.160.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E1AB113A1D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:18:53 +0000 (UTC)
Received: by mail-qt1-f169.google.com with SMTP id
 d75a77b69052e-53664b4860bso22917441cf.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:18:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621532; cv=none;
 d=google.com; s=arc-20260327;
 b=WYdaex/1oKbsp0KMkgRh9fWknyYH3X+Smy/715eUIzTlCYQ+UzrO+w6gIimMgb343q
 4L6oZACdHUIjK0vLeIxYsts39InnuH8NlW0fglzXf7d8SOx7oC/mmQWvCVaBQMiVIlWL
 ZCRURgo1CJikd5bRLd5Y3D4H7LaQTOEBK9sr+fZhb18EFDCUmXvs+e/TLz/xCa6mvkAa
 WFpYsYMW/w5QU20VVxZnp/1rJl3I1xgE6oNdICYN8Y5oGetBi9C1z8OgGYhT7AsF8ahy
 mHr1J4UJYrsSFuBd+XkSnV7W757ki53uVcIi12UPKZzN55h5W7JUXE07YEFg6NnJJc2s
 +oRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=hEs+2+SfRMxQU6Yg5d146em1Rh/tmM66pyfqBaJFzUw=;
 fh=AuOiC4T9GDyW4/YGK7Q0C1bVaeU28gtkx6zKGbh+WaM=;
 b=P01/hdspGABT8OBhaW2ESjhpacd7JhjSvQ0HC6QR7tHD2gEZXR+PR0qr4bvA2CqZyb
 AUHp6WJT06B9B2gpF6JT6TpiwkCTeH+90sY6DkcZ0zthKWB15z0lqNvVGTGN4OJOAmQK
 8pCbFu1m/GMjK/tGhmH5nxQLMdNdpXw2FV2b+8sRhO7P3ckbpup6ZNkrKLF7DXNJSFne
 YK30Xgy8PVxpshycSwys8fImrYOXJuKoLhwjqHfIeW+Rb6UD97kpdzpo3ub1qgVewu/r
 ICHdko1WhrtnujRwC2sDfb7oTmHJKkRvxITCc/FzQX9bZRm8YJDv2BQP9EJWYgYALbBy
 Fvzw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621532; x=1798226332;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=hEs+2+SfRMxQU6Yg5d146em1Rh/tmM66pyfqBaJFzUw=;
 b=etKsBaHxIZQaOgyNfiyAXQazminAKMODKVzC1Hrz309h787DDjMeIlCVLvt3WM6Jow
 QVVPB/b8+hiuRsSi/pHhTkBmlyNSiruNKn4lTQ2DQSHg/5MXXN/aq8A9TA37aYfvlNkV
 Q/l5jgR079UFFt/g4z4VlHa9+CMGusE5xYt0hOPJAV/cF0/wNpAxFbMVXEWPsSOzY+vD
 u/dwqggo2Cn58qahTMQVpqHeR+5F6DT+KI9TW/imKNPlt4ytkFP9LweQye/nbennYx96
 MwdKoCJvms9UR26d56T237/9+OCS+/uteHwZVfVq5qnLmJI5cK7FiOkeV43xlYyb/ets
 dTxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621532; x=1798226332;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=hEs+2+SfRMxQU6Yg5d146em1Rh/tmM66pyfqBaJFzUw=;
 b=EjRmIRzy6OqCDO7NFPyXeM5Fw7bc725Houp04rw5J0dUyoLBHU4n2ezNBH+uGOYp/9
 ZbgLOU6BgIfX3remrgsPHOE4TDDM1B83lSoICgDEZvZCmlU2juIs/IR+wMztQqaLAnHR
 cj8GpAL6Nv33asaKkIZgAQcYglBQgfDzZ90/5XR6iHngJyTRlvIuBS/JirObYJdfeYf9
 +bb3s+N3n4ZjSvIzsfpxZY/SNA4lMR1uS32cs8WhqpqtRNL4JvUIdpczr3YP3IC5KBS2
 3C8uZi0LGNRD5+85JUNaIQekQYDCk8wHunwHPqM0lWUtZxIL9xBUedikW7YJ0LvM5vh4
 KRuw==
X-Forwarded-Encrypted: i=1;
 AL+hErHuQhs05sx32haals3KZJ6vywWH2w6Uq6v5Hg8Om+85Yh47wqYH3R5BmRUcInzqTNAYBJ2tz+0Ok7I=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGITS7qIkt0kQVNYMkJKm2uTjiz0E6K0AheCrZ7kbQM1MuLdyte
 OF9ZpNOVLolCzc6MejSRDX8cPLi/Ldl2+SW1TrfNgX55lfhw3OJtGdwKlmfkmWBqOKae/h1DHdo
 wNUcJmOrzkcM/OKrSH5SERLPfZMLDYCkX5yjsbKvK
X-Gm-Gg: AZFdTZeHQyygEIVsvp8Z+apHR1eXIzAlREmRJUnSC/RDvvp8lJNilxeQMBFwpSrO64x
 JxkCKWnlrSQuHXYlUfwDE8zrUEkb769nEEPXdo8MCXppa9CbxjHhfYfkKvX+sCCwehPZffCOJUt
 l9AMTBVvOa/hvbJ+gM/C1rT2G+TV0OT2fw2XiMBrLsdvwx9A9fTuTBr8M7EfkM+KT7GCwm+5eAr
 L56ldkY/s58Bf43J10BDBROF9X8/AKdoSM2tpW43RkM8qgwy0U/nARFm4j7dDmdXTqMpkvHuuFZ
 q5sBEvgME39l0Ds0BH+z+obh6xWOg0J+9FgSZlMpvfetVq+XFtIZz8r2x96dXOpE8PjDqk8ZwS/
 ZWVOJXYwG1b9y8GRIESvKgKAI6SuQ5vPn2UXK6HyiqaSmtVvtW2cpYL/CNeeh2TJiIq1wk0nH7C
 W60bJ65aYnWQ==
X-Received: by 2002:ac8:5a48:0:b0:536:97a0:cce1 with SMTP id
 d75a77b69052e-56050af36e8mr111805941cf.52.1797621531356; Fri, 18 Dec 2026
 11:18:51 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:50 -0800
In-Reply-To: <20261218-vkms-all-config-v8-40-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-40-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:18:50 -0800
X-Gm-Features: Aa3M54o0wK1tW2gcJbyEyJ11DeCeGZoSj5e6EKjuJHtGB58KcT4-PJ8x5cKtUEw
Message-ID: <CAC0gqY4bhzJK=bbbX8wAUGGDMsXW62kPxV=hy-LUmE6=aXSDNA@mail.gmail.com>
Subject: Re: [PATCH v8 40/42] drm/vkms: Introduce configfs for dynamic
 connector creation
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

On Fri, Dec 18, 2026 at 19:28:29 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Fixes: e822da2d6a205b79429509e111415a0a04864c05 ("drm/vkms: Add dev_lock to protect creation/deletion of vkms devices")

As on patches 02 and 12, please drop this intra-series Fixes tag placed
after Signed-off-by.

> +			if (!connector->dev->enabled) {
> +				vkms_config_connector_set_enabled(connector_cfg, enabled);
> +				return count;
> +			}

While `!connector->dev->enabled`, this lets userspace set `enabled=0` on
a static connector (`dynamic == 0`), which conflicts with
`connector_is_enabled()` (`!dynamic || enabled`) and leaves
`vkms_output_init()` skipping the static connector or creating a
0-connector device. Rejecting `0` when `!connector_cfg->dynamic` (and
resetting `enabled=true` when `dynamic` changes `1 -> 0`) keeps the two
in sync.

A few other edge cases in `vkms_configfs.c`:
- `connector_edid_enabled_store()` was missed when adding
  `connector_is_enabled()` to `trigger_hotplug`, so writing `edid_enabled`
  on a disabled dynamic connector still fires a hotplug uevent.
- In `connector_enabled_store()`, the disable error branch (`if (to_remove)
  { if (!vkmsdev) return -ENODEV; }`) returns without rolling back
  `vkms_config_connector_set_enabled(connector_cfg, was_enabled)`.
- In `connector_status_store()`, status is modified before checking `if
  (!vkmsdev) return -ENODEV;`, changing state and then returning an error.
- Per patch 38, `connector_possible_encoders_allow_link()` should return
  `-EBUSY` whenever `connector->dev->enabled &&
  connector_is_enabled(connector_cfg)`, including for dynamic connectors
  (it also currently checks raw `connector_cfg->enabled` instead of
  `connector_is_enabled()`, letting encoders be linked to static
  connectors while enabled).

Thanks,
Mark
