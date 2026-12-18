Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED51C606A339
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:15:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zw8+gLq0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 58CFA11394E;
	Fri, 18 Dec 2026 19:15:47 +0000 (UTC)
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com
 [209.85.160.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8413B113890
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:15:33 +0000 (UTC)
Received: by mail-qt1-f173.google.com with SMTP id
 d75a77b69052e-56030093250so33444191cf.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:15:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621332; cv=none;
 d=google.com; s=arc-20260327;
 b=Mh4cDAjbaLXfaOcIdUhjWvlQpR75E1z3TvVp8MB3TtrKi+LQ+I+pcMMfQCZp2JlrUU
 A0jZQ97+t5JbFWnX0NClGtFbmK/lPIxOPvtHob3Qo8bEjGDpkiUZm0PCRIU9DNfL6GTo
 +OIE+WHE72Rtp6H1iF3Y1EtVcQ00l4rcAOL/YrnOlgGNVjgwDdhCacgUimblYoNcengY
 nW+LKT2YTI/Rmoc0aw2pDEfG3gzCUoBESV/yX1oUnSPYTlEglHD1LqFtOEmXl9W87aNf
 I/6i1pOjo+8WBuvsyBIZvaBxSLOD6EQSM91pAJRmq/bSWFLQMvZ7AGrQTqiYG7KO/LEm
 yYgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=9nApIVpdDFSJkF9OKhlc6d70WUSvcnyJPgGcPFQfdCs=;
 fh=zpgOBhLdmwhHjlY8rKtrdYjCBKJmsARYRNBwsZ/U4/c=;
 b=BOJmmoqL7PRvccn8V6qnZdDgR/P+mWThLnDuJG3AvDyEQtr2R/oHSWOnS9hU1aE9xs
 gsOjMQQLqji2BqG2bISO0ddRuJyrJa62n2LzETseNJ5OR087wqnYqmiyEViawUNM3jjg
 dgzSd0dpFtCwimkMat+eHZgsRzyD17/VYj/Oi6uEmLvpDIEcW6ehf5wAl5fhfThYL6Zt
 tz+gClAXhrZXlu0NbRY7w0lIAkCrtSN6toxomTpFsBVd+TvHJlx9TMQ/0hbfoobwbmpr
 8xzslQ2BarZD9H5ijJ0xnJRh0uRgaPGQ1KZNxw9w3PULyNxZ1/r8ezcicMrH8h4IgPPn
 x09w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621332; x=1798226132;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9nApIVpdDFSJkF9OKhlc6d70WUSvcnyJPgGcPFQfdCs=;
 b=Zw8+gLq0M06YnRSjIw1VbJ7bHLVUIknk4HsK6W01s3jXNOxre6h/EIO9gZ33kDPPLu
 KI1JNromJTSAosQh+dVSNhsH6TVu/T1Zr1UTQdK56ITsQyCwChDyUHugRlCK+tCIqPvX
 GjLz/CN7ASoDj1WqbTYbjjWr+bvb4nGkIzAbWQmCtgjokiVObm/dtWygjCkHvdrGFy5r
 vHzBAhBWgWZOE/XLvLvPAxxAa2UrWJtKSPB/DhP5PZTRx7zqtAfCVPimjqjb5zY/utTK
 9u1OXyY2RDH0ZGVeC3o3gEHK4tqEMnbHArMqFD8oIllvK6GMg31R4QyxC3+Iw+24f3Rb
 Erqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621332; x=1798226132;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9nApIVpdDFSJkF9OKhlc6d70WUSvcnyJPgGcPFQfdCs=;
 b=2PkaN5C18zlzKmmVD8xHdmJjfTvdREwewhEivAIq4jMOuJdrZfgY62IcpnmVfVbfgM
 qaZjsDSr/tJT/udXP5UH0HQW+7RR2sCgrgeEwdsKVRGnAuiBww0sHmAjY+BC2JCJHcpP
 NsppxpaR5Vd/WBe7Q1NOzaCHMCcPSqCdshz1Q/XGldjQuyyRIAC7Ce7DXRsHgqCvWiCY
 +YZhkhhBSBNFyowxGtLSLW1BHP/Mh96425jGCi3Qpr8vDpBFg4AphWPrNeqpUwWqMbn8
 TnnruqZO5Uk6lrg1h3gb3qyymk34Y5qXNJxYRNPYNWv6gDFNdDnl96mOSEiDXrC5coT8
 21yQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFv1nbDOcjo4MzGiqx7RFJW8XrjlkLXfnlycAQu2M2Ye3gcbxLauxFq6fVv/z0XlMDs/dhAnPXodW0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFcUmFNiYTfjk02c6Jxbf3u64biyoSsDq9AUQfwH9AF97Gm3LvJ
 QadUyba7jJg81euaKFvEv2pYI2oX/1SbfdR0P0yoe4pImAprxK+LA5nRosUZuSWwC9wLKoR4/QL
 tz/opAUnF3XEdHU6FSA0rMnljifJlEwgteV+KpYHb
X-Gm-Gg: AZFdTZcje8IokxFIArMLlsQqS5TvNSowoBNXvdKkOlv9YsrFmXftbVSKUbxCN8QEhpr
 2tHNx0tye3cPoT+/8BFB6WvMIuXEabH34allMArWo59/Rx8KbKGPktbnCfxgLWetfuaFngQMM3/
 U5GAL73LlbI5HT5Tx2zW3EZjNFnTtPs6kaaa37YVZW0wbOnFEha6Lgjs0dl3WfdIV4tRgteCCyM
 5bHV8/5EJSkcVhmWawmgxbQMoZSu4eu0+fJvTwXJjtETVR937160Dj0Eeqn4g6yGO7S7aHp3bwG
 SFKihXunnP9Yrg/qtgjTX+7W6ejUEMZSh3MzyPYv9o1hwmbhmxjIBlXtNGUkeMIkvqS73IaiaQf
 b0zvJde5XjJg57bCV0ofi6TFRMsFkflSjGTw9ivOPX4A4kTVI+hhDmeGEDke0ARMr4ZynAEndho
 IILV0UHK6L3w==
X-Received: by 2002:a05:622a:54f:b0:55d:34f7:3d19 with SMTP id
 d75a77b69052e-56050a518bamr105772871cf.56.1797621331016; Fri, 18 Dec 2026
 11:15:31 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:30 -0800
In-Reply-To: <20261218-vkms-all-config-v8-5-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-5-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:15:30 -0800
X-Gm-Features: Aa3M54oVjv3oTeO_qFoiAEG1XlbvlNaXLySV3rtojWSZa9FSW8hjDwFdz45puAE
Message-ID: <CAC0gqY4tNobosg=g7Tm8EGGgz0C9itGyOQwc2_oVDK_TF=ikig@mail.gmail.com>
Subject: Re: [PATCH v8 05/42] drm/tests: Add test cases for DRM rotation name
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

On Fri, Dec 18, 2026 at 19:27:54 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Verify the DRM_ROTATION_FMT()/DRM_ROTATION_FMT_ARGS() helpers.

Looks good, covers zero, individual flags, combinations, and the full
mask cleanly.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
