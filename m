Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A72606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=feYjNIyU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2EB7B113A09;
	Fri, 18 Dec 2026 19:16:30 +0000 (UTC)
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com
 [209.85.222.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 60CED1139FA
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:16:17 +0000 (UTC)
Received: by mail-qk1-f171.google.com with SMTP id
 af79cd13be357-93a40a9a01aso125184685a.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:16:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621376; cv=none;
 d=google.com; s=arc-20260327;
 b=ZIbEmX/FeUZH6r4poZRvTPWK/2DDQ7e/XI1RarhE639erxYZhp/mwFdtRZ+i3NOW2q
 qcfaDVA09tMzs44Xt5RZZ0uUB2CQEv/4oaCM5DHsDQUOKS/qp0WRrIaGM4PPCwzLmZcQ
 k7h9cNQI+yhPNIMSJN84nVfHDxC2e2wBCfu0ghXEfvhj3VbimzigUHK6QjouXwGoM0sI
 h4OLTy9fL7TzXYBnKDOkCDROVpAOoaz+M58S1rjfE/9FLlqXmyEmvMM42La2tbA4Ia8U
 jPKi30KZiW1lgBB34YJOT5deQSOxhOvbibTWJlcb1zTH8uG7iI3+FmDv/c8Zj7bguTNa
 67FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=RIqUNvienG13EUdGwrAI9YCgYoXo9Ycn6iLYqlyR73E=;
 fh=Ibfyxzonp4oAMPSOciaeIXzge5b2qYyOHSGWrtHjODE=;
 b=QMFIQoRapOMDDcTY7k0I3LAuu+hOfPvWMGhEydq4ys/aGv8DJv/eDMF/dtBJFODnyZ
 9coLJEtT2Nly52Tn/+f4/NSzpPyNsmkIA8ExyllvYO4+frrkruHRfwm3xGVa4BrqNXc6
 kAudBOJjBirYFJ9ReOzA1e+5NycraepJa7qAd6f0Gf/uN1j9zqViX+XKObhbXhfUC3YD
 /VJCbhGErRJbX6a0A35cthLumj1QZ0wdIxc7eGwE+zl6lnhLvpbBVqtcTlcWZ0EHEie6
 wr2m5DUF6vYT0s2iT0sOWNV0sPhF7jHJDBOWAjhgxOIjE99XyIvaIBdb/4GGDeW5/3b9
 Kchg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621376; x=1798226176;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=RIqUNvienG13EUdGwrAI9YCgYoXo9Ycn6iLYqlyR73E=;
 b=feYjNIyUrGaGgyiJ1zz4MTDvFTQmGe8JYVwLqATo5r/JuhLFXW+TR6XgTB3jjAWxjb
 BZ7REmFkjZ42f2zPrxm6Vw5LX/nLYMO4/iTQJADWtM+hp2kv0E2dga/7Da18Lnghwhtm
 +aYqLcBoL8ndPjyZvzl/DJ2A9MnaauDC67gRe4I/h5lfp/cHFbaAl6IYktamp2tRCHKM
 h/yxAoVjj+xgiXRpFsceOTdTVECRVKlPjObVdLbZlu1ItzzdcX0M6zU+TE56P96tvJPe
 /WWbS+QaAK0wW2BmBo7/uzrfCIAhjYSOWfwINMWX5o+B1Y+raf6kQniKfnIFR5AD0Gdh
 CH1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621376; x=1798226176;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=RIqUNvienG13EUdGwrAI9YCgYoXo9Ycn6iLYqlyR73E=;
 b=kd8uhQlJcQ/4aGtO6tc2ZX09GEcr/8KSlbs4+j9JPl/mqjoWUDGb2VeH6yFAVmoGS+
 bK0sUGnoXw2cVWZ/lU7dY7Duxm/+j7B0ghu0Eimi62qnhYmrM3fRGWjF2LLQ5qysBtmU
 zqAGqE8VFgYj2pPyRn5yGmPan+wKTuEo8RQQJA4iadN3/kc0dw/u36QjQ5t8FCSY62HT
 v6+mU9Dg8IApJdgY3pjlj5k+rWhxi/7HPyB6SL22A2Jx6oTPxjN1BqreIv1tN/Wgp0Nd
 sIPQc0NAvwYsyIM78lC5b5KXsDbm6XYoMnoReaLrRb2rCy1N2aQ9T7z2L7ByhaLP5CB1
 ITgA==
X-Forwarded-Encrypted: i=1;
 AL+hErGYtCrqDc5l8vJh4CSsRj0bNZQB3KSOsqYmRCIVuUGcUQxzDoB6hradg0fK9uwvOAd2nRG7EzAsbh8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGyBG/WxRBAgb7QccC7fvMaFGcaRoC78kQEXFHljvhAagnAYD9e
 6WISKaZFfNMkhk9vROEvzcBWbT7/eJ7U6E79krn60rjPOiVxhqpDOo4i94jjvb3VKJ36fvfh7mE
 89TOnTWzQU7VLfWvINlJtYqOoWA8yKDAVIAfNhWuX
X-Gm-Gg: AZFdTZcw7YLt4V3vVr8mCdolyWho68D1rfBF0AlhJeyUts0YraW2f9zdHenz1/fEga1
 U02qWzoBScciPhcH/QySbCQZjuAVfsdJ63CEEOZkvse/Mn8X2IssY1FtN2Qx7zZGCWn23QKdC6V
 2O3M07VN/5MkbUDeBTNqthyNda4w1OaX7Bo7y9mTYz+UCrggjsFbvjZAZLGbUXhELdR/lIWRwGi
 130QoIRqM5MR+VquVyyin80GIHk0cEeLNUvVq6ibNzLx6GpzfUxTeSoEhmXKKHvKyQOghhJEeyN
 u0BQP8NGKfendtZDS53ksNUDI0Iwo/ovu3wEaZqNvPQDVAmx7Z0Am3EsSDnfO/ltlGOe4EpAx0B
 +vuTT7wu2y0Y/uVjRJC9iSp1o518BQbBXh7dqpYmFuphrClb9t5humKOPehv/dQg2XpUHFqOIQF
 pjP9/aFTGKtw==
X-Received: by 2002:a05:620a:a0cb:20b0:94e:2bab:2ef4 with SMTP id
 af79cd13be357-9515a54e281mr133483585a.17.1797621375784; Fri, 18 Dec 2026
 11:16:15 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:15 -0800
In-Reply-To: <20261218-vkms-all-config-v8-10-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-10-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:16:15 -0800
X-Gm-Features: Aa3M54q45anR-xFXRk8PF0UQg5zVhJngx3jdSOTNW2tAs9ELM4pE4glEEHH2IMg
Message-ID: <CAC0gqY7P4-n07C00NJ4V3xV2gm9svq_yJBKmtik0_0FHnBKjQQ@mail.gmail.com>
Subject: Re: [PATCH v8 10/42] list: Pass const pointer to list_count_node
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

On Fri, Dec 18, 2026 at 19:27:59 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Subject: [PATCH v8 10/42] list: Pass const pointer to list_count_node

`list_count_nodes()` already takes `const struct list_head *head` in
linux-next, so this patch can likely be dropped when rebasing.

Nit: if you still need it on an older base, `list_count_node` in the
subject is missing an `s`.

Thanks,
Mark
