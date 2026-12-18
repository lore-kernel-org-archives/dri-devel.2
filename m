Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12087606A33B
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YvSfX0nq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41BFD113A1F;
	Fri, 18 Dec 2026 19:18:47 +0000 (UTC)
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com
 [209.85.160.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8394A113A16
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:18:23 +0000 (UTC)
Received: by mail-qt1-f177.google.com with SMTP id
 d75a77b69052e-55eb0cae896so21417011cf.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:18:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621502; cv=none;
 d=google.com; s=arc-20260327;
 b=TQf4bIgKlQWnYMgTYcIZSQPXE6+LuvjTr4Ygo+pBOx98cNoz0BK8lP3Mds96fTFhWN
 9GFeh35gVNhhlAlSoeIswm/cAFP724XfOhNGqNZJl+fM2Q3cpSwgufBZbLByNJK38KGa
 b6g3yKGPJkAxdH95SD0nmzei/7UE0bWbJxRhOdIjrRQpmMNPICg5dIQAhg1ZTm29EsGT
 oTF6vGCXKakquUpPf7Df9ok2MIeUCujGi0Z3AiN+4+VwfdjT38E7QQ7oSMuQ4AJtiwga
 vwltskWWuBk5Ps+7AhgirI31g7xyiC49TGfQ6Jl7Bdv6rQuXEoACu7YY0woEx761+b/b
 vR3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=jKRhA2gYE14GTaurypkFG6uTmEGIrY5FAMPHkG8kCXA=;
 fh=s6P0YR5FRUoWiCD+uMJRAYPWN8S5JTUE/vlHMZfd5UU=;
 b=qx6ONt+U71FuRrzOLE7VO8F1Sj7blr73TrGeykGifm/+WLuqCIn3uwb/p6yFAWNKen
 X2bhZjZQP42aL4Dn1p0s0Ialz+VWXeuU0L0yBKO73gDianI/rq8SZbh9kVHoUUR9ZrVR
 jZQRfVuLit6/hT1GAHPdrx7bVxC1vcMQb0VrjTeHpdjdoU8Gq05bjLIZKvSESenoduoz
 jGMwQmWcw9C9FRKh2LVXU/9gZxRlngBBuh/vOk/5Z+hhdLAXR066n4fJBzqfmBAGTI3O
 OtnLoyL4Ca3VR50Hw/i2+4jEVumpe6XxEbEdG/WtWrOvaRaykVOUTpt+akIsRefqXR6e
 ZZfQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621502; x=1798226302;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jKRhA2gYE14GTaurypkFG6uTmEGIrY5FAMPHkG8kCXA=;
 b=YvSfX0nqkrThzKSb2pQSm+xusqOi7grYp0B/uqU+mo2oQKMP2HLLdlEKlwq2izW5Y7
 8DdzF9IFjm7/aIFLYEuAR+PBF0tzgVp2VFSzqFB5D8skTl6r303OUu8K3maJ1gycYxPh
 pu25Dui65snwAChCfMeIOQlqdsbT65L4RYQP25lyec3PUQ5H0Zj8IBn+QXg9dVz0teiN
 vB45YqgG/jOFhuthi2TM4knBdFcr9XFTuNijcX1ggeEUouIGIGFwK4xoa0vTIMvxYpVv
 QH2MrSEnvZorfX8COO0MVZKLmxrc19wLmOG07+pETA7AzCZiJDquRjrRFHNogtZLEJvw
 UVAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621502; x=1798226302;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=jKRhA2gYE14GTaurypkFG6uTmEGIrY5FAMPHkG8kCXA=;
 b=mwK0/0yNbatpcKKY3MrIJo56w7Yl0++waSaU5h5QkwuaEfabbg57J0+5DO4BiXvWpe
 Ou1xLdx9rCg9dC5cKe6nA+hSkMXTKXCZvlz5TkD19+sFwegHNI7ytVH982tzFSiXj4lc
 /EDaLf6eBqORRdyAiGPl1s0knXKmWOuw18LnJZPQ8EKgEMk82HfSE0c8GgS+AJVwBxad
 JLNG3yfc9QSR+lLqcAqIgYpiMyMPADHrLTG5WNq9S1kyeJRt61WFkJQqgQ7oo1mbiDRu
 KE9tzwdP65RIHXdEIIQgf7/Q2+cyczEsI5I8I3rlny/cY3JhboMj/J8odMeM2j04SHkr
 kj8w==
X-Forwarded-Encrypted: i=1;
 AL+hErGQ+HS83HrdeoIjNCwC99/4wlMkDlFbPimec3alznMIXzYvI7Zph1DCfu9tC3V7+ZG5WGLUsU+rkX8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH+pu3f6uSWcF3zwMx5Ci9XZsJ93IpwM6lMWZSCY2wkgXAYN6UP
 v2hTNBeQp2i3YU64o0Z+9ARd6hl8Fg+eGOL2wrb9qC/CN+kERQ2PcTPKl5tZdjyDzaGTNXskXc4
 Np07VyL17HIynPq+CWNzbw+kd7liTc2Qis71QgI2v
X-Gm-Gg: AZFdTZeqv4nykKExU2WiGeBch0D3BE+EVkqGsaGhv617yCbRC1XR8udTJHpyJZcBg9q
 BI6azfrmKXIeQs5wc5aTuCv/GV7DNBmaQMZ6GSf/C6lbwd6QFvsUdiYI3Nhzvc4gGRLcUUboOYg
 6XI3SNeD+ic+LSkOqgNHXqZpHgFu/8nCGBFLgBoVF2NNtwye+jsa/KjU+5TK4yN6nlEFVW9GK18
 g7RpxGXJZIZvPyll84EQ0/stOGOFInzaoiPXuqoX9Qt8wRde30WkNiTm6dfCCpj91XB+uMYMxk0
 WR482NhMVXDkAC64lIlMxk+W/SxfIZ1gYORAaP8dW+mPC49f/RBgeCmAr4xR7EQ43jzNlIRbgZH
 UkdRjCemHdc+J1cnbtyye1EhtHVPobw2xCxZ6ic4M2Ms6w7j22HCOpA1R/f7nBCl474ano91MW8
 ZUY+rmzHWzXRK0olmoQnmUernMuiMkvbw=
X-Received: by 2002:a05:622b:3c3:b0:55c:d707:5994 with SMTP id
 d75a77b69052e-56050ac9dbbmr94202481cf.32.1797621501821; Fri, 18 Dec 2026
 11:18:21 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:21 -0800
In-Reply-To: <20261218-vkms-all-config-v8-32-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-32-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:18:21 -0800
X-Gm-Features: Aa3M54qcBf09-pK5BWugPOVrMcEm7Im0kmrdW8VXL9x_4Y2i7B3bfa_a4tRtTZQ
Message-ID: <CAC0gqY57wkTsLpJSBY1s0oEq-5xJnw_3dmbKR=mjZgStTvKjpQ@mail.gmail.com>
Subject: Re: [PATCH v8 32/42] drm/connector: Expose DRM_MODE_*_COLORSPACES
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

On Fri, Dec 18, 2026 at 19:28:21 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> To validate vkms configuration without duplication, expose list of supported colorspace for HDMI and DP.

The code change itself looks clean and matches the sets already in
drm_connector.c.

Nit: the commit message line is over 75 characters (checkpatch warning).
Once wrapped, feel free to add my Reviewed-by.

Thanks,
Mark
