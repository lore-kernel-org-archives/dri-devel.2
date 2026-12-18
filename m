Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54936606A686
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Djbsme7D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6216F113A20;
	Fri, 18 Dec 2026 19:18:47 +0000 (UTC)
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com
 [209.85.160.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DDE8113A1A
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:18:36 +0000 (UTC)
Received: by mail-qt1-f170.google.com with SMTP id
 d75a77b69052e-55eb0cae896so21419241cf.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:18:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621515; cv=none;
 d=google.com; s=arc-20260327;
 b=Go6a9MrevhAs+2LaKC6RbMX1JRajD75u1Zex5EFnpq9QmD1rC1GWQvM/r2PvakBw/Y
 RKn40ARBFbsUPzciqeGY6fws0BXHjG5tFvg6rY7xFSgb59XIKVimGpw47re2AE6awuBu
 nzPgPvbNsww+7MloWGdYZFw0yjO0dQsqaLODqUAf9gqPuH88pEhn4G0nxvVRpvsJ9gZv
 RvaV0vu3ov3Z+InCUwvew8k3IMgJrPztLtxBXyMaFP5A0t3lsOfe0vaJnU2tKdlP5rV7
 +FKcLttc0MFmLgsz+SHnK+t+TU9A4OWpo4o+Gw1xKbX+I7ipoUPHkaTbfTZLUvkbB4oT
 GSiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=nvLZVy4BE8Oqqb1jMp77cOeHduPbDSmpu/Gw6OlpXIc=;
 fh=IGiYldvB+PsJYVebTpLDbso1QVZHB1+ljsfHfnv/Oek=;
 b=kTBX4/CqWyGuh/WGmLeuKbBA4XkOzM1wSszJWyxsMvUH7eDxnmpseyKIipfN5+fUZ1
 ffnCgJ/LbKpXcpfEm6xp6hM4QN3Xg4k7QfUmoQRj7n5zThpPe3MSrPMfQNN2YXvyHAWt
 72RvEH2s+Kww2VDg/l2EtHoBiBtjeWMmi4BiCg/qPDgvc4s1g1zvWpOTZ9tIRwGCAj1v
 xBx3M6xkBY/LXYBuieTFfbw6YtRYfbE9RaZVkGJkNJeTakG8o1qss4wTqor5fcmGY8SW
 ueHEwXssIPELKSnyaQM0L/yIiqh8qUnuOsgzPn30zJs0td0koBiDBkKAXDOMZh3hYmlm
 pAkw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621515; x=1798226315;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=nvLZVy4BE8Oqqb1jMp77cOeHduPbDSmpu/Gw6OlpXIc=;
 b=Djbsme7DrZN1ge9WTMKqEKy5/AGW5X6NoEulO4Wke9opd1vsNcgHRjlHWLFbDPjLF3
 LYHrDJjmVw3CvO/JZ/Xl0SNFBM7qlp9fJnOfBu4/YjLi7B/DswZV+47uvHrf39lhszec
 zGGAaQdL36YiHIUQU27HyeQyEzThdyOt1Dzm0JLj65DdnMajtejF4MvoF/E9bqCpsDRS
 hed5Wb7KXJoO97bgh4U0VLM+oYA+IHUJ5uM05dLViCYUO/sTLcfkEfOKT6I+EFiT2dnM
 4vEyDxaRfsqAerL0gRCgI/vGq/+gY5Rsmp7DKx79N9LO7zcU12dNLke3+nDQoUpYA3JS
 Ofnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621515; x=1798226315;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=nvLZVy4BE8Oqqb1jMp77cOeHduPbDSmpu/Gw6OlpXIc=;
 b=peCEqeHq/mkngwMmsnL+kWd0ADvelmCDm6ZtUMPNQ79V+yLpehN+YRCGvEdApZgmQ3
 3kQuiNjHIjc62H2HqSVRm6dnhqZkj0IinzYfiQyj8VElA/SpbZwiWpzAEytiILLgXWPM
 +/4UrnCbbFLA/lMj2I0W4fFZo+mWr+8YDN/XvSREAkUQCdJc7BqN3Zlz2RtQg9yPcsL/
 16vD/Hlqs1f47Yc1ClomG9IETTJRX6QblwpZJCecOhBsVRb6dXWGx6ofgURPeK8tJ175
 ivnWyU6P7hCuBk8vMGI8XCd802CF5KZzRubhKXduAD9UfUALXHfp1mRvMEeXFjgJj7Fa
 mZtw==
X-Forwarded-Encrypted: i=1;
 AL+hErFKEJXErP+ydKMsNX1GvRfBOtYP7JzypGS+IybIFHzOFRXeL87pfU+grkPL3IhX5Gvjh5902A32dDE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGyjr0X9bttfWitaLd6kgaDgb6oei163HScWcXGxnpYEWgolpLo
 KOHdnQ9HwZ8/aunR0C3kkth1nKs0VQdVS2MU/EXVVnuaafljgjAuuGQRO5ZzQy3cqm/M8b+6rA3
 +K7HvvlUs3UXBn7RLvYjsCUMpqdMLBsS78ar6p8ch
X-Gm-Gg: AZFdTZdegjfWFJWSpjUFVkdZQKHpOyOEqstBwQ328QWaqVgB6R9dgkNs2rQMViZRQN6
 2DBqpZv2EbnK/sGLRb62Hayl9r1+aOXHzjVeRiiWGD7Y0yuCEXyyzO9j9jXnaLZmf8rDy66BrQE
 u5yy0kcJUjPGaCpY2jqTOgYCsA7HyRKeCBt7FjsM/IGPU5Y5jfKGolGf0DgvLe+VejIOrtcVgjE
 IYSXVDUoaQZI53a7zLkbzYCAbK+1h5Zz81DjWf8jqwbO6QHP9MqFLjHNF9Hyno0TVvsL+xGy6eI
 J/nqBR4NKEj4ACUpg0bHars4ukUCjHEqf+4mJDeFPZ57n8ZPxavlYrsmHSP1i205smDYw8F5FVX
 wBbHCohXlQRe08tQf0+npcSDIVivm4Sy7WXzE23p00fk7J0RdGmKX22Kn5aJnpd8ONl8o9gBkqK
 H+WAeJc51t9g==
X-Received: by 2002:ac8:5dd1:0:b0:560:288f:bacd with SMTP id
 d75a77b69052e-56050b125eamr117821971cf.61.1797621513951; Fri, 18 Dec 2026
 11:18:33 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:32 -0800
In-Reply-To: <20261218-vkms-all-config-v8-35-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-35-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:18:32 -0800
X-Gm-Features: Aa3M54p1LbgZfx5qT2--85gKgYcz5jhMwYT44pBBSFUvgUqNZBYDyNzHQyphY34
Message-ID: <CAC0gqY6hXx+4LfvH91_ZPQ0SWOGDbFs+p7ctxA=E7jv_PxZMpw@mail.gmail.com>
Subject: Re: [PATCH v8 35/42] drm/vkms: Introduce config for connector EDID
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

On Fri, Dec 18, 2026 at 19:28:24 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	if (connector_cfg->edid)
> +		call_rcu(&rcu_dereference_protected(connector_cfg->edid, true)->rcu, vkms_config_edid_rcu_cb);

A few things to flag here:
1. Queueing `call_rcu(..., vkms_config_edid_rcu_cb)` from ConfigFS
   depends on `rcu_barrier()` in `vkms_exit()`, which is currently skipped
   when `create_default_dev=0` (see patch 03).
2. `if (connector_cfg->edid)` accesses an `__rcu` pointer directly, which
   will trigger a sparse warning; use `rcu_access_pointer()` or assign
   `rcu_dereference_protected()` once before the `if`.
3. `vkms_conn_get_modes()` takes an extra `vkms_config_connector_get(cfg)`/
   `put(cfg)` even though `vkms_connector` already holds a reference for
   its entire lifetime.
4. The commit message still describes the previous raw-RCU design
   ("readers must hold rcu_read_lock() while using the returned pointer"),
   whereas the v8 code pins the blob with a `kref`.

Nit: in `vkms_config_show()`, `(int)edid->edid_len` with `%d` can be `%u`
with `edid->edid_len`. Also, under the snapshot-at-enable model,
`vkms_connector` could just own a `const struct drm_edid *` under
`mode_config.mutex` with no RCU or `kref`.

Thanks,
Mark
