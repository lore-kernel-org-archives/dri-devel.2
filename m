Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2276B606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JZl7O8/L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81E481139FE;
	Fri, 18 Dec 2026 19:18:14 +0000 (UTC)
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com
 [209.85.160.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1EA18113A16
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:18:08 +0000 (UTC)
Received: by mail-qt1-f177.google.com with SMTP id
 d75a77b69052e-5430f70c827so23608391cf.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:18:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621487; cv=none;
 d=google.com; s=arc-20260327;
 b=dsgsUrsgdy5wM8q5Sg9lca6LBZFc/s4gU4PKW6RLaibXlGl+j5g0uqKx+NE1HyZZuj
 4hWk1s0Scfwi2MBmttJgwFtkzAy1ooGVog/mXTuCXpXUByTDMguM8Z2SANhzh6j0pXjH
 hfnPlstkwBYRwB3RmfpWA8ULsuiNIAYlc2N47Zg//XUOlxHhgIHPV16tt9S+eApd2vNq
 UxIxijP9r5kD5/MpV36t47E2NR1DkFMj9NZbuqBe2OyhNoubPk1yImEcvy5HTMkZGeyG
 1pjVgvvWeAyeeOngDZFOU8w5LKVi8OPz5KTLQsAZd8P96/d4VM/6QWhtqsyZMWCMSjsa
 BbtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=INsiPM0ht2NrQFiwSa4IHxLjVdyupi2nT+DemJh8AnE=;
 fh=FJRNmHNITpqCnENhv6/+41puJx7tT9D/5ro+jAfIXqQ=;
 b=CFmO+RXUaNkTaI3VpoS4xEJvnoowf2oLTP7mo2LKXd2rrTWnaLiWntVs8XFWHDCfzo
 9nfO/8xSRgEDy+yhBhEXF5HC0FEfHNLVSoBbtuDko/Zoch7YrP7Sx9L/Ep9nDRnoU7Z9
 yF1Hz4RTbceIxvYRA1VhQl0dXXAqGd2L5TxfuXCXcLoyqVM1tVXHRn6SIh1Nm59dolw0
 UGX2M6GflyREGlIoscSR/ZsYI6FP9K/bWt/zfmq2B5PPHdM2IKX+SuDgVFl1jkgm/NTV
 LK2twswjNSVO3pyxtg4AIVW17v0mWn0Csb0Bi12cGDxyySNJT3RDMEgan09u6RqW4LZm
 V2FA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621487; x=1798226287;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=INsiPM0ht2NrQFiwSa4IHxLjVdyupi2nT+DemJh8AnE=;
 b=JZl7O8/L7PefhNRznma8zxLPY9Ct9xqh5ymtnG4yoDUEgw7+CyMEgeypvo5ds4VN2T
 D34DzyeJ4qM8/IIytuL3yEiFy9twV+vfNe0NgO6PVrLLsPL/mR4zBQhHp7eDjpq2ZHp/
 lLO0NXDbHDyjVEtJc97xTTv97pgWXIq6Cb9POnAWL/6pJanU55m4aHi9jzjb1nBH2zaB
 /IAaEpzFM2AQrfBJ6lxx9Vsi2kvIIctwCdQpLpvxKn7OgyJJmZy4MbfsV6V43q7mHM8Z
 DRibHTsGwR7O01FfSBmEkX+UDKt0Hlza/JSYHkJlH5G5VzL5q2v9egTr6K3ZgkjAnO8C
 rlNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621487; x=1798226287;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=INsiPM0ht2NrQFiwSa4IHxLjVdyupi2nT+DemJh8AnE=;
 b=AC3bZAvaFEo9htjOBPylAKIXHks4A1ny3gEUp8ewqbGERqN9Weo1yzGoddXo6zobrm
 P59xDgjMhSrJOs8NrALebFpYLBJSOO/i4JF86IS8qItpTKZysQQP49ifq1V9EqGRZJKT
 Ml8hM+1tcVSJ3iwvNBJqFXaQPyFKYytKRWPyRnJ9DQma3YKPoVAdhyJxp9SkhV2OcOtm
 WFIwnX5F0s2QuXD78nFVPEj/+Mlpt0st8jjNaI2NxYK9a7zurBAW3QPvzvHfINQ3xVt7
 HoTrTBi5iQkREB8KeFp8yvTaq8/4Ojyd6Ml3JZHv95If98HA9ysRaDAnU1qeFJzPHkfw
 t67A==
X-Forwarded-Encrypted: i=1;
 AL+hErEeyIoNcFLw86lLDZTjMw8JIJKaF5R16+VDxO8Qv/ERU71WhpGrRwr2flo2YyaaWCFSbE3axxlX710=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uERAYcrJTZJoajsAxeT8wd8oSQmmuQvzzzIPjqVcRrxj3bbZrwR
 +UhRLOGktjN5eIfPJw0dcoZaDN5kev1/wC/dxUD63pEVL950ONrRkCj7kh0jksPzMAOrqYWJQXR
 eRJvmGPWOor58+0gYWv8l2O67DO8nyvHUx2BSSVQF
X-Gm-Gg: AZFdTZcaLjanh1S5mlqa5gbrK1VTNl9w1I23UqbOC+QjWoOzM9pPYkkaCg261zNjJ7h
 L+oivEcjqaJnGrV6hcIPIOq+K9HPTmYDKlTTrn2smgOic6OUHkPkvhM4Cdt7LjvV9P93kSlYDwe
 /UhL+/MJYI5UfVgHT0Y9a40xm4m1DBZQJXeD2kdkcluAO07RYbOoKw9BU7GdJBHl3BNA6q2ncee
 hmanQX8B8a/PhnBzkFuAQmQ26PAQoFkHSKqzlQoaVAc9lf6+YiK0H6n/fwrh6QxjPqZr5GU+peA
 EHobE3oDM65zJZkWe63h5WaYwns8LkyAODYc85GQjLY9AsVTt2d7yAVPCug7FGH+8m1mcAML5yN
 50fHs6fb59RBC9BDfzsvUoZ0lMFk/I9D1zy+uUuXk8LAIYJnfv/JUW8HMdq6TNH+fnMYwVWLV6V
 YhBjXkUTrjRQ==
X-Received: by 2002:ac8:5a0e:0:b0:55e:ac9c:589f with SMTP id
 d75a77b69052e-56050a9fde9mr103212141cf.16.1797621485776; Fri, 18 Dec 2026
 11:18:05 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:03 -0800
In-Reply-To: <20261218-vkms-all-config-v8-27-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-27-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:18:03 -0800
X-Gm-Features: Aa3M54qBLrSaEihMaQJ5qmEn6AtlRzQ5vsS2zwdzWrAqXHPfO5sUcKdgnQMl8qg
Message-ID: <CAC0gqY4=CRQq47iY2U3w9pwbr=9VxJ+_L5jH8-FGKOgMQ-vVgg@mail.gmail.com>
Subject: Re: [PATCH v8 27/42] drm/vkms: Introduce configfs for plane zpos
 property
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

On Fri, Dec 18, 2026 at 19:28:16 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +- zpos_initial: Set the initial zpos value. Must be between zpos_min and zpos_max. No
> +  effect if zpos_enabled is not set.
> +- zpos_min: Set the minimum zpos value. No effect if zpos_enabled is not set.
> +- zpos_max: Set the maximum zpos value. No effect if zpos_enabled is not set.

Could we move the vkms_plane.c error checks from this ConfigFS patch back
into patch 26 where the zpos property calls are introduced?

Also, `configfs-vkms` and `vkms.rst` omit two rules enforced by
vkms_config.c:
- All planes on a device must agree on `zpos_enabled` (either all enabled
  or all disabled).
- `zpos_min` and `zpos_max` also have no effect when `zpos_mutable` is 0
  (and `zpos_initial` is not bounded by min/max in that case).

Same note as patch 26 if zpos values above INT_MAX are not rejected or
fixed in drm_blend.c, since `kstrtouint()` allows up to UINT_MAX.

Nits: typo `imutable` in `vkms.rst` and `deticated` in the commit
message.

Thanks,
Mark
