Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D582606A68A
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mJQWibYi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2752113A19;
	Fri, 18 Dec 2026 19:18:41 +0000 (UTC)
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com
 [209.85.160.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 59CF9113A19
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:18:27 +0000 (UTC)
Received: by mail-qt1-f176.google.com with SMTP id
 d75a77b69052e-56036ab118dso12721441cf.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:18:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621506; cv=none;
 d=google.com; s=arc-20260327;
 b=Kcub2HX48dJCpsMUU0GfufWUxY2HqFGx+Uhq4u4i3zQnJNYTyT3gPNc3TnQoDQdpQZ
 g8qS5rbVtuPUn4ecGXwEKa6i9tzV+2W+Us6Mlwb08/x18aHQPFCQYYSqd0LX8oWHTVRS
 yG1f0iHYI72grZMbMxdAQ9Fan/FeXCWDYSocc/mtWbV/yHkxDRJGpeuKsgvOcMeneyoV
 5uXxYbB93GbDKpO9pJyJoYrqA4Ix2s4XTsSieFeLkZnz4zEfyImlmUChu/7hlvi1RAU/
 BNzaGHpt15zjfwUzEQOc7k8yG0rFb8EIg7XT/Vl8r7mAbBlS7+KgGUdK5RHOTfvZk2Ya
 mQzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=nR8UEsMfdYoFwtx+ZbCcFnFK3YPp036dNl3FaQ7gm/g=;
 fh=7jVZHiv3C9G2nxspbaMO22HX8feGYOGh1Zmuwwv9ukM=;
 b=MLq3rT9ReiGW3AQNwSa7zNFEr2RQWa14tlwEzf1J9ceJz7hEV8nFgyKg5OZOOkpL1n
 sTXZNmTHdk78d9SFQbmRNmL2vNLfL2J5RHF191oBErelUBiuJnJHR9wA5Mgsy9ATjZ+F
 VeYI+xVSgxOtx3u4yVYHE1cJk3iavmN46FT4jpez0USW+xQ84dCVhQl68swnW77TP+9/
 ycbBLLMuLcTNxCT6FdG+LUMkKlTd1pQIj9UVk3SDSoZDEKSKVFwa7b9zfwlTjoKqaIDX
 1zwQxeQLCBBgLSPUwnie638VNVNePzDkYOIBaZ4JfR9tFIW9ALtfLhAZKOOb3LIHrOLH
 trEg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621506; x=1798226306;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=nR8UEsMfdYoFwtx+ZbCcFnFK3YPp036dNl3FaQ7gm/g=;
 b=mJQWibYi8xtoq99Bgp+DRTVnylEDVdk6/Xweqof+Zc9SLDNyFRYIiIm9b6ecCmMY/d
 aPYS8CsCEhwCoc8GKQU5Rg9llrCIF0L2pJ0eo7lD00zzsA8N2wIKTtEwc37fHysp6V1m
 t9Vip08KtDJNsKtBto9OTG9nzwFWPDAMDlXHa5dAEbPsvslIMG4NXQINWoDT4mq4kwsL
 ilEy6JtP3hQXcjWzVlrcG6Tfsilr4oJYag2YtdPJXRI1kDqL1YsWM+f32lJ7TQy5zlX5
 d83xlAmi4klhFl2rsrC7AYJMNyQBwbszm0nVEWWkIGATuSQh7jNvQVeaLkfkX6ge+ip5
 +r7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621506; x=1798226306;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=nR8UEsMfdYoFwtx+ZbCcFnFK3YPp036dNl3FaQ7gm/g=;
 b=CmgkWuAPEge6J9l4eeftxiJh7L2qW5aoZnQxjSiwdZiPcdBWvJ3hwmcpqOaX8+wWOs
 rtssDcd6tYJLyzasvxpm81oysMutLirs9WepEtK7Rc2Z1Ee27xPQw6EVq7ZtWXJYuwwf
 nW5IRS2JNy3E5OqNNc3Iw3KnNlEvaWwiG0R6+SpK2hLb9HpI2coXrGvXSMo+TXAxcqTO
 oPXY3WI1K+rwQWlyKyIxwpwiQt88hzHo5lBkdgyrsp6xfiIgWE6VDaP6qQm4ssNfII2T
 UhzfaWxAdvPmLy4TM6lTrWK/lOFGCQXcXo70NCkuuOZasfRO6ptiWbNB3wkiNFz6L/D+
 +GKQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF5QY1IFe+sg1olFpiHFApx+u5GVOFMpPp340ZvboPKxNok9iVtkwyi5WDUZnpqoq2vJuJquWy2A2E=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF7A33XVVpb6TLjJP0hJBFukLKKsDv4Sos7uAPDIt0HajV7sbgR
 QC9L/+pbTwNwznrwVeG1LtyAc+4CpC2cgkHFEc7d4TbEO7NKAG+VJNX/G2DfozBLx1nrzqAhzEL
 r5PmizHAVPARfIk2nL8WV+1GkNrDop+B4zk1gkEIk
X-Gm-Gg: AZFdTZeJAQ3VR/MDFalju63Ag8GVBpbIWdNjurbJRmujSuIFnEQ3hSKxnxxpiz7O87w
 8xCXKhnMxuiYVQPTy+aXdidiTRSaueS5pSvJxxM1UYsDygstMd50Siieg0dvc931lZPCz8uqs8o
 nHbR2WaLdL1taeQpI+VGLovTzddpOWWIeHAmDIf9OS0XXdu9tC7Xhq0nYy35L00jBqK9pYVoHmQ
 y2KYRwWH2hcS+/KzJIrEkNBPVN3MXW0hnbgINFQFj3TcUzLK2Q8vY0LifJ0PkpyDxF7C2//2j0g
 N4g5IideaXtlNo3vHy5rE8s0MUl6UCeCng67JfFkEFBZyzPAazkblL5Fyf8VDTaZs2v3zMxWiJf
 i9TWQF1i+d9AtWv68rylMAf5dcrs2rVp5t9LkUpRxIwTbSQGcNxxfRdqAoFMJTSoC0nigRfsCTR
 Ujm18uLmpz+Ss=
X-Received: by 2002:a05:622a:1c15:b0:55e:b0c7:532 with SMTP id
 d75a77b69052e-560669b9626mr16914111cf.22.1797621505611; Fri, 18 Dec 2026
 11:18:25 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:25 -0800
In-Reply-To: <20261218-vkms-all-config-v8-33-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-33-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:18:25 -0800
X-Gm-Features: Aa3M54qFBfqBB07uLkBIoT9N4KkYYBp2P6oylpmPsQtH392QJX_OtoGFuS_lozw
Message-ID: <CAC0gqY7O1QkJv2gzp331O1SA7Jtyk9V8ZHvX8YRfCqRfU51uVQ@mail.gmail.com>
Subject: Re: [PATCH v8 33/42] drm/vkms: Introduce config for connector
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

On Fri, Dec 18, 2026 at 19:28:22 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	vkms_device->hdmi_colorspace_property = vkms_create_colorspace_property(&vkms_device->drm,
> +						DRM_MODE_HDMI_COLORSPACES);
> +	vkms_device->dp_colorspace_property = vkms_create_colorspace_property(&vkms_device->drm,
> +					      DRM_MODE_DP_COLORSPACES);

These two properties are created in `__vkms_create()` after
`vkms_modeset_init()` has already run. Inside `vkms_modeset_init()` ->
`vkms_output_init()` -> `vkms_connector_init()`, any HDMI-A, HDMI-B, DP,
or eDP connector reads `vkmsdev->hdmi_colorspace_property` or
`vkmsdev->dp_colorspace_property` (both still NULL) and passes it to
drm_connector_attach_colorspace_property() -> drm_object_attach_property(),
which dereferences `property->dev` and oopses immediately.

KUnit only misses this because the default device uses
DRM_MODE_CONNECTOR_VIRTUAL (`supported_colorspaces == 0`). Android
Cuttlefish configures eDP/DP/HDMI-A connectors, so it hits this on every
device enable. Creating both properties inside `vkms_modeset_init()` right
after `drmm_mode_config_init()` and before `vkms_output_init()` fixes it.

One smaller design note: vkms_config_connector_set_supported_colorspaces()
and valid_connector_colorspaces() allow subset bitmasks via the C API, but
vkms_connector_init() only checks `!= 0` and always attaches the full shared
HDMI or DP property. Either drop the writable C setter if subsets aren't
needed, or create per-subset properties when requested.

Thanks,
Mark
