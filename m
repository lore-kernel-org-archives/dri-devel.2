Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2339606A334
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eesXlI1Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D610D10E22F;
	Fri, 18 Dec 2026 19:18:47 +0000 (UTC)
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com
 [209.85.160.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1959D113A1A
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:18:31 +0000 (UTC)
Received: by mail-qt1-f175.google.com with SMTP id
 d75a77b69052e-55eba406428so25736281cf.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:18:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621510; cv=none;
 d=google.com; s=arc-20260327;
 b=cGBvt/w9cUfLpHSYbXJ8yjMonxlfB02j6jlM9PbLeZGrc79g3ijHItCxkMJLn+CQaX
 Gk9xGVumdwxQGvSKaZrqqFMRneMWCJPWlK2eKwsUMQyb5zpKpb5r5ZK9upF308W59W/A
 nFwUW01Dpmpim7vs7GPf0a82/ip2DYBb12U5foIcgD5X3zFYTgkzkmIbKpYTWAAcSgas
 k7hqsvo3gN0f9URggQBskvvuydUSPJ/nMid/lA2Rl/AyyiVBom4jkZEwQU/C/YW2Ox6A
 tbSJUCscHztU0P4JzQJFfKllnOUWWjDk/sfdOnZ0SbmBGB2AGEEfkRPZ15GTUdxM9Jlx
 uBvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=h6XlkdwHzcQV7DxnC1OOJ+/oYRPIdphDN9fn7zZg0NI=;
 fh=5J5V/jxRmHE4KS+gAFXhl98y3FOPl8c+ln2fN7gcC9w=;
 b=CdyToZ3zfpsT1yl1MXXUaRtGY+W0VC/zNzGsOhFeNf81QSM5Vgp7m2M3bQdl309dAJ
 9smNFQs4dfpEuAnklqXSajuuQ+fbuwmiKPOmvw4uQEcDhhqyHcleYAn1hvu6sdx/wgLN
 QnhPskWYRlkKVk9YoAioPW1FJVUCuMhhV4pn9hof0fTejPgt2h1sPBHvnixSrRjeGv+5
 Q+P+ZdzQacTzglBbrv+84Qtg44EWxHr3EOJTfVwJbbpeYjss2LM2PMX9c2Lo+CJd2kfJ
 wJyQ4Igw/pjZl7zgvwFJx38fQfr0q09LLRm8DzmSPY6snOqo7BDNxIg9zqklsYj1c9r0
 eTtg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621510; x=1798226310;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=h6XlkdwHzcQV7DxnC1OOJ+/oYRPIdphDN9fn7zZg0NI=;
 b=eesXlI1Q+83z15CpK2UltBaAHcroGo62OwDNGy2bI3zTGSxmdsUVBIcBwKxIGTyGwM
 9fnvPXcUsOuQLAJawVqp14qv8o8iJmn0FAIV5RNVRhTHv5CoCO9/HsNG6aUvgzYqZ4EV
 FIxOtwXM2UgSiX/pB2kITMAKIQsvQOukDSk01oJVnorTuWoaz0IC3au55ApsgsMBxSPg
 sp8kY5eh+49Fa+WFSkWOGY9xmgvvc+sRotmmfSj/hg72yXVP6THepUflTIUOy7hpG1Zw
 nvhwvSBckSLd6cyeirL3CcwNkL6DOBwGYfXCjOycDPK0bow8GrIKBzMtZHUC+WO+fX5G
 gh3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621510; x=1798226310;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=h6XlkdwHzcQV7DxnC1OOJ+/oYRPIdphDN9fn7zZg0NI=;
 b=FvLc2SgO1APn0h4837KoM6+5lzx4oV6tN7amk3wxjkJcyMaAgzqiIWrkBmivsqDzwn
 HX93wSsXLwTaliUNg749/ORWobhhMbofRNjkGLJ4XLejDRbN5QRi/ogdD50suJdWHpXI
 t9SP1MWKatWFRtIVGsxizrx30H0488TDiOyUmZ0pFg9TIDnTrJAsYDaj4KU0R+C1hdMa
 yATS9RWuR5bQneI6Q3kYbgSC4LEv5OpmfyN1hU4hPNoRUEzCEzjyRQOIaxgohRgqD0KD
 CZRwk0D3qft5xncsR897D6xMHp/wMPXUqY0LJ5j4B1UWIIyiYm3zp+aTSGDPdDzjv/Xz
 VPEA==
X-Forwarded-Encrypted: i=1;
 AL+hErHce1kpxba9a2C3b8tdQWL42ganm75/hi6t8H7p6e2FdBMuhFDBRwpsfHjryIXvxUBqiFrReSzh1Yc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEbEE9kBomFg+n2fIVWDVr2fB5e/4FbJgaTLynnJV5Wj7QYWF8J
 Qgg0bWeKwPTWs8FWNa2uEm2A777dJKNWEYcpBmZoDypgu1g38uTGe3IRZfOhr5p6M7I18+toe/V
 OmtdoRghw8sBpYc623UmOTGqApTCQLSi8Ilgqf6H0
X-Gm-Gg: AZFdTZcE0ETPyyt6Z1n+HLhzEorOKowuKX/w89tHiZID5BQvc5N/M7ntapEV22rGKOk
 ztukdwWPY5WqlvFvRDrDUludwlVbdgqP29sS4cj9sgBwjuNZAGIvlFspNOYS4CR5n26Oy6KusLa
 6FSAb8XIny5dmAEUfvACre43JRRBZfhKwdHlfiULiLBD/R8GbVQNMuNUhI5krHM4ldxUl+IDJzQ
 gilu/vmKGGX3r7TDZib9wOhaCuOMR8CJDo/C7okO59Gk1BRQrZUxJq2CBW++4gCYGLm33S0gm7R
 2HWpFf4J0imHpH3GZX7TwctaJjOGIM3qebbCG1LJIyQMbPc9uJ/lKAtOEYBN8ahgi2Xa3gF8N+T
 +ZzMjFSrhy6x3e3lborDjzItjheDMyrYWYk0sOMKZJAvJv2ApXzRek1FbdVoTVf1+tSbTyUtqkX
 xan+kVNURpzg==
X-Received: by 2002:a05:622a:1b89:b0:560:2999:ed6b with SMTP id
 d75a77b69052e-56050adf542mr103259101cf.58.1797621509142; Fri, 18 Dec 2026
 11:18:29 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:28 -0800
In-Reply-To: <20261218-vkms-all-config-v8-34-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-34-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:18:28 -0800
X-Gm-Features: Aa3M54qowUK_Lq64MhKs9QdOdcHY3bM1-uMgNM6NtRvns8t631rJqL6Ztk3Qeqs
Message-ID: <CAC0gqY663LvrXG7gz7Q+eQTDhPeJdYceU4dgG0+06+b1u8Mz=g@mail.gmail.com>
Subject: Re: [PATCH v8 34/42] drm/vkms: Introduce configfs for connector
 supported colorspace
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

On Fri, Dec 18, 2026 at 19:28:23 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Add the attribute supported_colorspaces to configure the supported
> colorspace of a connector. It will allows emulating some HDR features of
> displays. This feature is only supported for HDMI, DP and eDP connectors.

Two doc/message mismatches here:
- The commit message says `supported_colorspaces` is added to configure the
  connector's colorspaces, whereas the attribute is read-only
  (`CONFIGFS_ATTR_RO`), derived from connector `type`.
- `Documentation/gpu/vkms.rst` says `HDR_OUTPUT_METADATA` is only created
  when `supported_colorspaces` is non-zero, whereas patch 33 attaches it
  unconditionally (patch 42 fixes this; best to fix it right here).

Nit: `colorspaces` in `connector_supported_colorspaces_show()` should be
`u32` (not `int`), and indent the line inside `scoped_guard`.

Thanks,
Mark
