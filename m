Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C986C606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z6AYfNPP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 360E211392F;
	Fri, 18 Dec 2026 19:17:21 +0000 (UTC)
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com
 [209.85.222.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD88A10E7F6
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:17:09 +0000 (UTC)
Received: by mail-qk1-f180.google.com with SMTP id
 af79cd13be357-930c0f9c1b1so306218085a.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:17:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621429; cv=none;
 d=google.com; s=arc-20260327;
 b=lF1Cj8/ajzj0HED5758ESs696iDAzzFv5KfPxsafx3pQnaye0sioirLwtF9e+2Q/os
 n98JdcxIOmkkEQIJCYLFF6EgxOCVY9hrinRKZ+JgFaToTUnS4scx83IuGO4MXQfmZ2eX
 d3vaiESOZrH+2v29Cvf/5Ck+4MuEvjDI1tdppBthChhs6rujjnST/Kj4Xv4daRkqZZM1
 35+MsME2r/ywFF0UawSF/x0a1hCDHNgcyE5lKlNNNxcEXcN+UkMAtbzLvBtKih3/5ay1
 fS4ya7IRqelE8HNTb5RBDvvpe7zBvEIr/ZE9OmHADL/TBUp1sQuH5WnrEogpJcVDmMNu
 EMaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=BH403Fy9JYJAwDWtXAAY7k9LptZgMuUh6BAF7ZmcvGQ=;
 fh=rIqmJ2OmFb8rw7A7IjzQLr537dTYDhyZZAk8nScm9Mk=;
 b=pjcZDoo9s9e981zGiOuv6ZIkJBew9ZalQ2apz8ZVu87XMBo7AtllKiH8nfD4tKAS5J
 E3eei3ff0m+TWmsw8me3/4QxX6c2lA/N5U6pjzLkBSPVUBcIZ+9/24d3AOBDJnvcdnhP
 AxcP1vNFnxVJAMGsL1z40ca6pD4yE+4eg3khmFEa9tw0xlCMZHbKX+ao4O8zmg70a4mH
 2mrx0/j7uszOFX+JFug9y8NFJyYlS6fgh66gkmdPi0lwJQ9PETfTWOe0WA7wY0Ef7Uk7
 xuAwk1wyCQCToB1kJuBPwNltZ7MZj+cW26oSLpHU7XAGVApPJW4djROLyZYxTndbR/19
 hz1w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621429; x=1798226229;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=BH403Fy9JYJAwDWtXAAY7k9LptZgMuUh6BAF7ZmcvGQ=;
 b=Z6AYfNPP2ZHFWhZdF/eZEaeQnfUOL2tlYhT34oSIcQ4OAwaoQzeUwhOK6fMcDkUUnf
 PFs453F8t3+BJzPc9ASpicolshrdFaH2SeKrxqxKfH6ldfduMxT6jIsm2BXCmtXOEP7G
 fapueHAzpNKgifF5I/oj/UB/TfpBLk5NeAs0rJ/Q7By+DSpJc+P38/UNFDYQH4qilZN2
 PU3Tx+u6rZPRrUWIyKsdAFGhTmFZ1HTphvhe+wVGgnGa26r0/BVAj8zBhDn42jY/LLAu
 obPEcbFwGFXFoq8w8DYqXTN/PjOnex65lqkidULyBLUi3G+7jReHt28sLFn44m6YTS+P
 NeAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621429; x=1798226229;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=BH403Fy9JYJAwDWtXAAY7k9LptZgMuUh6BAF7ZmcvGQ=;
 b=0Qxp5IOHYuAKHiQFnih4NtfQETilS1lYGJd+V5IbYxJ/JLFUAfv2LUibzDrTmnJFsf
 MRE0UvepQ2GsvZvykenK3inhT4G4xO/+B6f01+Yfm+6djlg4l3k8ZBVDJVF0sLm/6zy0
 4Z/TN9lZ2tiNNkhoKsxMhkmvvvEmgaTYOHwtre9quy3neeHQlJS4JDx2nNg3mcXbntsH
 tg3q6rgwHeqwFNHJK+bdPflNFeDbjbVUI3cEWX+msMfmOpQ8ADkVvPPuF4daiPyjwitn
 NNtLsw/o/f833MOyWUzh1zM9uLYCipNVNxXIG4+oCgr6R28ux84Ia9TVBXAsdXMp25MK
 M2iQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE06daatosJkO/CxOVPv/4dmlCbZ24chvz035kw1xyx1gMgchMeA4hXJ1zB8cf7KzJi8qk4ChoFaGM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFaXaaHZQTyphXUAqN/wALf+gITEEfSSL6KJu7fF5DOQT6djIYF
 S7hLEdDMcNcpmvNRrNWkPRbDYTDsHh8pIDnRhoSaZB7/OfMkDfUHLobkplwlnEjZ0Em8kHt2eF6
 m7jrJtzet0xMxfVd7/RiJuxH8jgEA2TZmnfT/JwL/
X-Gm-Gg: AZFdTZeraNL+/sYXqMryR5Vd+Chg2zLZ5H6gBHRJiaPNT9PR5gYkJOOb3u+6N73IRSC
 d6paUKCRM758dnE3Hp+mH3+6Hq4EuzlZNmjG3xaYpyh/3SCueMCNbxqorCcy5KNSLPlYflCvi1V
 k13IqZ4YDvFw3Wy9JwpWGi5s6taZq1Kg4CNuCqIHEbgOu/11DRUUhpriMayzCBTTWzoMfftV+B7
 Q+c86NphjIlHTGlwCRjr7YNv0xvMB2aHrUsfu98wsAC7Zn677FGbFYCXsKWxK5fS7j7hVfNFMQw
 Bpee8J7vtJ6Xv7+JegI062vFUyUfQQyVDMf13BZjWTk1lhoZDJMvP2hLwU4Zs5ddAYPcGLfJh1b
 pbZvPaQiqdc+sUUlX7jrnVQShiqlF5zWT5hr4EyVzN1mNvJYGu4Dix8Jj3HRi+RYPpqWlOPrt2D
 48d5y3ZiYlThm0X3c3NO7aOyCntO9xfRY=
X-Received: by 2002:a05:620a:948b:b0:94f:9842:1cfc with SMTP id
 af79cd13be357-94f984228camr714133985a.8.1797621428281; Fri, 18 Dec 2026
 11:17:08 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:07 -0800
In-Reply-To: <20261218-vkms-all-config-v8-20-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-20-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:17:07 -0800
X-Gm-Features: Aa3M54pbCd5jHaakSVSvf52DKoImtkXijpruDbc-HG7TXRdXA4GIgOnQm_qkbQU
Message-ID: <CAC0gqY4B-m0qAxVLdWGtEJMbpPRd35EyJmD96tn37jj162xQpA@mail.gmail.com>
Subject: Re: [PATCH v8 20/42] drm/vkms: Introduce configfs for plane color
 encoding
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

On Fri, Dec 18, 2026 at 19:28:09 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +- supported_color_encodings: Available encodings for a plane, as a bitmask:
> +  0x01 YCBCR_BT601, 0x02 YCBCR_BT709, 0x04 YCBCR_BT2020 (same values as those exposed
> +  by the COLOR_ENCODING property of a plane). If set, supported_color_range
> +  must be set too.

The COLOR_ENCODING DRM property exposes 0-based enum values (0, 1, 2),
whereas these ConfigFS files take bitmasks (0x1, 0x2, 0x4), so the
parenthetical in vkms.rst is misleading. It also references
`supported_color_range` before patches 21-22 introduce it.

> +	/* Convert bit position to the proper enum value */
> +	val = __ffs(val) + DRM_COLOR_YCBCR_BT601;

`__ffs(BIT(x))` is already `x`, so adding `DRM_COLOR_YCBCR_BT601` is
redundant and only happens to work because `DRM_COLOR_YCBCR_BT601 == 0`.

Also the same base-0 octal / `configfs-vkms` read-back format note as on
patch 18 applies here.

Thanks,
Mark
