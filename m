Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D836606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Hl2WhLox
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53121113A10;
	Fri, 18 Dec 2026 19:17:36 +0000 (UTC)
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com
 [209.85.160.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE3A810E7A9
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:17:17 +0000 (UTC)
Received: by mail-qt1-f181.google.com with SMTP id
 d75a77b69052e-55ade1de0b4so21178211cf.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:17:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621437; cv=none;
 d=google.com; s=arc-20260327;
 b=fcApWR41e0etN/9qpfZQWiex1BYBL1tyhoulZdSojipzgfs+1HkdOGQGAF9PAacAXp
 4E2cRbX58ESMP7NIQ+umoOo03L2zGTVWC4UBdPOPvgyIL8kGQ7I7DoPud32hoTwFz/Wi
 7D1PWD+1Dh3ffsaOm8cy9PpJJvZSnaIPfrmNzPYvDnerq9Kgncz8NXQixFR/W2u95obs
 C0jtrQBuXsTWLRua46daAY8qjjCw5TkHH7r/XpBxetN1L/qDhUfyxcWKSrNzkGyv9qDK
 LFUbrHMfkVoxWy1xrNqgzut50niJOEKzB1EIe1UMhsPDN2oprVycB4IjEKKor9vVDUhL
 QNtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=zUJpIyjuI3Kz5LN4BzZrfxYixdqVz61+SjRNPD3FAl4=;
 fh=tOn4cS5HdPhl0m7UsKSrudUATRZDDeUzA+KqVph9OEs=;
 b=iJIQUU9VVEsgpfSocklwLMTx+iWEehv25kihX+B7Z/BEqFuIr6wnvnm+4Uh7O5vels
 Us8IrqP2216c4edeUpcEVz5SZhV20EDvwigm9/EGvJAZu3eslkorsh/Y0v/9eSvKAKig
 X3l1PWBx/+AhDThxEapg6e6WQl3tCHU1AQms18sbFphvMaAhC4uJvb633nx5UP//uaOV
 E1DFbSwcUP6beMcCIZ9gWcFcSzQ+SBdiNUZkuk6uFngmuu6oT+xWPvUrQdiGrC1fW528
 xFIbKRAKMdEWola3oso5G6EzSog3z8SxqZq/APSfRjHPcOVWA+jTZAcuoqqaCHUt/mx0
 Gcpg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621437; x=1798226237;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zUJpIyjuI3Kz5LN4BzZrfxYixdqVz61+SjRNPD3FAl4=;
 b=Hl2WhLoxFRfOcuFubhktQ4nwTJGuNoPFjQtucX0dUErc2Ryn2s5Y7AkTOKEoFAOl55
 aNu2PZtXcZ5b0XBxq+VqnV6/3L5xa/wDAtj/NKUHtwNa4dmJGo084hgpv+MYA+LDxpn9
 U7ea/9cymVbNnKNOQnfD5WP577dnhEdfbefR0AbUYmrxUb413x2mI2rBUU82F8FxgTBO
 NpZVW9Lr7gbnK46tpISJ6GjU5GbrgGsPMMVp++zFaCvDSVoLa2eo2iJDVknIwtVQAxOg
 VQvLP4GsM25ST39WtaQ0Lj4NPGKSpDCUjHELEdYLr95a/AZmlyYWCiDQYTJ9GwuXCjh7
 jNmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621437; x=1798226237;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=zUJpIyjuI3Kz5LN4BzZrfxYixdqVz61+SjRNPD3FAl4=;
 b=eME5nfWSivwq3A0gX53Yd0NEUYgmY7TdbuJ+a2hfcl/Fl/q59w1V0BWoOm4Onz/Awx
 H1nTdw6gOnp8coA4d/57H0OZ3a1Na09EMJdvl3VrgqtTfx4J/s/FMhxWoRzCgyv4rAF+
 CK5mwbUQZJGKdMdkH15ae+gy1hRS3FObEAXVGuJAteWtpcn7IAkKepw0ZMyzhtwkmXEc
 GPpDovmAysY/j2zP+AluX9Vm9b9eTQVg3KpTAPlP7HKDBq8QNnY4l9MqHV9ZhQwMg8pE
 hFZNC1LSQQ9AONeVN3M7MLwVJKxKtRjgKJWBk/5kz/Bh0m1TRu7TGyKwNYAruo7UyEO7
 wxhw==
X-Forwarded-Encrypted: i=1;
 AL+hErFjJJtD/sTbLt1GXNXtyr9JbKZC1CGTmzY95hjXxrZ9eurU6UVozaTdrt/CngLMrpGwY592XwobqsA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEVgyLWIY6RhQph7tWgyVjz3Yt9cGOLCxPAHBIci2swQ+1ORK3t
 G7W7ATxi0LsJdNw5Gf69HesY8o7VwACaQCGUF2sQrhuw/uDpDvS2WvIEna/yl7K9v4LIGdmgVej
 /tJeZYlpkQC9fGZ9baDCQLbojgeVirBm+VQFGnkYK
X-Gm-Gg: AZFdTZdDRJTJhuLf89aAZvZWVk2Tly1/lbKuitLoM9vRqEoI6EK2Js6GFRnnKdACrNh
 yuuDzi8wrGlCe7zLKFNVE3X4YdtCVO0xgTAhi6jjEd6xU5V4Kt0t9mM0fOjY2FVzdJtSiTJZCT8
 m57K7q2gtpPtvKdTIe0zXtwZd/lRYHevCW7+cR49+FSdZ/iajrCTdOz80EoonInFYB2hQnxTnfj
 NhUlE02ENcNrGUkNhhVQSdUNNjYIYWTOmXltHFeH+4jL9A+ZIhlJJPICehTE5jpN+8gGOfjttwm
 SWLyDa6QKkkfsw4FmLIlrPLBLc3y3yeJkCrtz90XsLk62+GNY548g4lyxhtaqx6jQGCQzyiem2J
 G3Np5hjTWZgQfKIy2bGATvgLXNXrgMa6pEAG1KrE/SFAFZP4fiZFcqpNe7zKF/27PWzwDqHL+N/
 LfNRjpWjuy9Q==
X-Received: by 2002:a05:622a:1b8e:b0:55d:2e93:ffad with SMTP id
 d75a77b69052e-5605d04e3b4mr55650651cf.37.1797621435882; Fri, 18 Dec 2026
 11:17:15 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:15 -0800
In-Reply-To: <20261218-vkms-all-config-v8-22-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-22-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:17:15 -0800
X-Gm-Features: Aa3M54rq4YIS5OYk0Xz1bjl4Ycm-z-XTnTuvlUBL3zY-GHqsKw_M42I43oeL3wo
Message-ID: <CAC0gqY4GTqS9oAJ+Ti_Zi3JqaDJPMMtyQX3Pv4=8Evb_U9j6NQ@mail.gmail.com>
Subject: Re: [PATCH v8 22/42] drm/vkms: Introduce configfs for plane color
 range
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

On Fri, Dec 18, 2026 at 19:28:11 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	Default color range presented to userspace. Value is a
> +	decimal number with exactly one bit set: 1 -
> +	DRM_COLOR_YCBCR_LIMITED_RANGE, 2 -
> +	DRM_COLOR_YCBCR_FULL_RANGE.

Two doc notes here:
- `configfs-vkms` says `default_color_range` is a decimal number, whereas
  the store calls `kstrtouint(page, 0, &val)` (accepting 0x hex/octal),
  and it does not mention the cross-attribute requirement that
  `supported_color_encodings` and `supported_color_ranges` must both be
  set or both be zero.
- `vkms.rst` repeats the "same values as those exposed by the COLOR_RANGE
  property" wording (property uses enum values 0/1, ConfigFS uses bitmasks
  0x1/0x2), and has a typo `supported_color_encoding` (missing `s`).

> +	return sprintf(page, "%lu\n", BIT(default_color_range));
> ...
> +	val = ffs(val) + DRM_COLOR_YCBCR_LIMITED_RANGE - 1;

`ffs(val) - 1` is already the bit index (`__ffs(val)`), so adding
`DRM_COLOR_YCBCR_LIMITED_RANGE` only works because it equals 0. Using
`__ffs(val)` and `%u` here would also stay consistent with patch 20.

Thanks,
Mark
