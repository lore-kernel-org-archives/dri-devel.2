Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48BF606A336
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nNYtzGE/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1439A113A17;
	Fri, 18 Dec 2026 19:18:27 +0000 (UTC)
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com
 [209.85.160.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B45A2113A15
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:18:20 +0000 (UTC)
Received: by mail-qt1-f175.google.com with SMTP id
 d75a77b69052e-56030093250so33486641cf.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:18:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621500; cv=none;
 d=google.com; s=arc-20260327;
 b=NGQMcSAtkGktBB7bYm4U+zlDLuzswHwuionFCzIR0ltUeB8S2kjrrxU7qnvJg/gvuh
 NxklnF6m6CqtK4nCpXKaU1aeYZrHNbdsAZXYxJ9uLlnxhmhTRLpAlRDURiRnPTVcX3s7
 /vFUQ5x6AKpYaUiZlpHDdzw3JpyhTsimeSJ42zf5OlcbSlB56ldcUet5E8o+VlgWbWLd
 0gLEUDJ0TGKxuCEn4uurVKIIIjWu+sW2Yotmn5ebE3hUJPouB0Wyiec1B3U31oNOQ8k9
 zAIwZLe5w6V5sgNcmgMqvvTM9wyFg5gwnwQ/zEfRYXA45xDNJ3/NXVT1LBm1GFAd9cHl
 9cNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=27GXnx8QgJZ3YkdjQUB+ovZwHoX/BKFQXCdf+Z+BkSk=;
 fh=nBRNuQNMJ74wrmE5BeeWzwNhT4UGGN5GX5waqzxMn+A=;
 b=D/jNMvClhgxnNFkE7GVr1d5ekSJ/HxI4bd76DDJ8gjMh+RJtP0/ZYefk1D+GwyZhho
 Ps7RzQq5KPQ61JXMJo1XO+w3/UTCwojRM3Pttp/bjcyYnZHm6yvRpDvxXT6ie57hnl3X
 siIo9ZkHOhPKI+BXySbOldfqkPr8O7ZKqtp+jJ3Y7nxtl/ilHGUo8H8XO/kbiDam7YkM
 KSOEAPUBp2fuBiuRpQqN20x3QcV5bF76MCduSX9bhu41DxYz/vv1+0YG6fGLg3wdMjxS
 sA3oUMG00Mav/+0rWbdDigM21jj/nnY5kYJV8TtDYLJHqvZVGziDy0SeJHVYe5BF+u/p
 IeFw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621500; x=1798226300;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=27GXnx8QgJZ3YkdjQUB+ovZwHoX/BKFQXCdf+Z+BkSk=;
 b=nNYtzGE/ycbiNaAPj1Zix2IsCMXGpjdQod8yi8zHuXoJ4KROnJ1QWce9VwmpOaCXaX
 CtCKpLJtU0Z88YZqaQBmc4Z+RVflhB85vDq4XNJQ88wWd2TQpBjkA/q5cdffrSsYR+89
 UFDpF6BZCtgEfeVLqCpSorO1umGv7VrExdZZetZR55aBwHQqjOM9XMWvoRjDdo4EgJbj
 ydHStsPINruiRllX+GceUOT+rUD3v85OmMzSGOeIkS5N7E7pOb7xzkRx5IgNIbDMbMdf
 kb5IGYYiA335ju4Y6e2PJEoOGDTfbCeaYZyr/sxv+10mlIx7bhzSORQUCk32EnqPTwn4
 D2Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621500; x=1798226300;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=27GXnx8QgJZ3YkdjQUB+ovZwHoX/BKFQXCdf+Z+BkSk=;
 b=d4ucT45LkY9F3zZUJZIX7A7w7k2OGGRbub3GFWIszEagAgZ/kxkWEdPu7ROggbOkIe
 Er9DSa8L5bJUU2kMeDmfjTu4ctr7NRN6ZzOgUyxOBKPFcQKOvNJaGCoEBKQ3a7JAoUjW
 EHI6D9Ge1MTFdS4P2h96ncNe/WjACHEM87GIQJiL/hBnivfqucZAQJCDNU4VKT6Yt3uM
 yuhNGb9uz0KXBxm6QYqjIfDlM7dn5T0SwPnvRSFendskQ8OvvEDXu6AbncmyrVyrqRwX
 zoo79rP8OmtL+KP82sGDuhnydFClLEMqfomjFP5YasHfsWnasCVrAywQrVZrOeOdFAzq
 VjxA==
X-Forwarded-Encrypted: i=1;
 AL+hErEg/tRRZHj9RMw+X++MrgH7xH1eoKjovde6s5kNXxP9nMKohbtNziT1fTUybKSLdUJOn5TqpNOq1Kk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFAhZrJLUjgpwRtnd4h2a/Z/NwPK0neJxc4iuFsdQ5dIu5RFk6+
 ICvC6NOr6Odvt6B23CxvAHd7IpGl3TRlsvC2a5ScBMnNrF2QOUjRBHXpjJRHmbe54N4kXs7FDn6
 uCJUkBdjFd418akEnK2vPkAETka1vGgUGpSF9YFN9
X-Gm-Gg: AZFdTZcKKMra/c8UPAaFWj2vYSbuKpfeGWlVEdwsXcuujwWaEzYROXwn30y7fdplaf7
 /hfSTuBcIxqHe7hWy+hHZIgYjhzZODKuXwZR+mAxSohGZSgapWjvFs44jHhw202eRNHxiy4bMa3
 cc6REUl4GQkM4wTAfvtuhE8xiSZdJB0ArqbLMP5cw2DIcsf0e0SxXFYZYAKMPHZ5xe7Fsn2MkhS
 7596WBfzl6Cv6/x0N9zLdxV1K7bYsY6qB/BKjKRZ21XvXQboLygMI6NNkbAAm2SPtVxTJCV+K8W
 bLVMn71eW0pM/a6f0F6C7LEcl9C24oInKxCXHM0vPp5NuS/SMzw9Az63Xi8swjNTj3uFYidbF5C
 4RWwd4SgbZFDNp82pFo1gF/mBSXmQKi594qh9plR7/jCLBFhcq0UnylNBY5ykIZpFNuF52dxPWV
 tsAdLqQbceWw==
X-Received: by 2002:a05:622a:a20f:b0:55c:cfe6:80c0 with SMTP id
 d75a77b69052e-56050a1eaf5mr93237841cf.26.1797621498868; Fri, 18 Dec 2026
 11:18:18 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:17 -0800
In-Reply-To: <20261218-vkms-all-config-v8-31-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-31-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:18:17 -0800
X-Gm-Features: Aa3M54qJzBrVJQNBz4YQZUM5P710oOvDHX9PGEq1nk1UtI1j3vjjlfTGFpbuA70
Message-ID: <CAC0gqY7myLW2WBTLfyjW98J-ptQcBk=t-SG83h=_d3e9_5Wshw@mail.gmail.com>
Subject: Re: [PATCH v8 31/42] drm/vkms: Rename vkms_connector_init to
 vkms_connector_init_static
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Louis,

On Fri, Dec 18, 2026 at 19:28:20 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> With the introduction of dynamic connectors we will have two way of
> initializing a VKMS connector. Rename the current function to clarify
> the case.

Clean rename, looks good to me.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
