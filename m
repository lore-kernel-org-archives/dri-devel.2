Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90233606A682
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kLbEV/Ml
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C2B110E9C3;
	Tue,  1 Dec 2026 15:01:56 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62DFE10F9AE
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 15:01:49 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso105962245e9.3
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 07:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796137308; x=1796742108; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=OLtgDamrUOkr8cX0SItt5prjLtRrPFhgZsjw5zvkHDY=;
 b=kLbEV/MlPjqEJcntUgJ/4UMlHgb3iJQngCGmBoFWpa5wkmDtMZ4xP/y2I3NxJ3d1OA
 wLHa66MrcNXqbAMUV9QivTnTlky2tY5u3tIupZDr5o7D2fF+czZ2cl2hifhH2vT3nkAB
 QvFZPHw0Q/uoKFJS+LN6pHGwBjkksajb6it4Csaq8jK/5MtOr2MyOGn+9k/ry9s8hlDh
 fmAIbERfGm/SelrRSTuhhOlJQNrL+myKlkdzWy75jQu7o802+L0njypuWLWkDIQPiWj5
 /C9jxVm30dInv8DUWwpor2WaOHHWEZrxoEaUvqZ5biCzyG1vOnw12JU5jQRhrTUCuyvq
 MyPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796137308; x=1796742108;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=OLtgDamrUOkr8cX0SItt5prjLtRrPFhgZsjw5zvkHDY=;
 b=Pi+44tzQxiunLfRvAfv2MIWjWXaSMiR9W4hZIMxfNRZx7GeBhxsYVW2M0JXOop1l2Y
 3f+HVgCmaRvN6/WG9jVgBcGSrfcxfdpI3MXI6Ctk7K+z3iCxmQ+qTgBwvEQbfUALjLrE
 mlgYC1juBQWqKb3CyWeO0KNMCPqvxYNji+YjXbHzWM0V7aUnlfBmhP7EgmS3x5qsDKGn
 1TGWk4WZP6yksJKrwFKV34ZEhGmSHicsfsnK99mzqPzH8/MTjnlIXmGL3GnIR/O+POlb
 h6OCjPm99ud8qHOCELR5WXsnAh3MM94k5PxAnGDaWEs6kMCfmFo/LEaQunRKtdY1TG5j
 YzaA==
X-Forwarded-Encrypted: i=1;
 AL+hErFbe8jTrjeFWl8ZC4kl1N8qJSJxQEzykue6Rlg35LpM1t0Psz7+yWfwlswJAHgzCXM5EExiqEvm6Ek=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9dQJTYAl646SxJO+fhVew6OwiiRDPCM77pxjqY5zVcVpBt/+Hh
 czb/YlyaHFviBsBLep6WHpUQR0NNVhLj92CDh29zphOYcaUCzhhAkdf5
X-Gm-Gg: AZFdTZdjIznLwXZt86UZ+BlxDPQ+QSrFEH5GaASA5XGvkEhD4g3889LdxgEbRS4x9IS
 /FfsvkhSaoryJcSw/4hWja/+YdExryCFCQdug7cna22ydQRcXrr574YkiXdzXo8LG6CoZxhxoR7
 s+H+sDu3M0iSb7hRXsVaW+4O+TnDGHAEKbYapQK92gtkOS1rnqmxg71YsNZ1VN1xlaIUki2pp8H
 OaB2Qxf2TCwb35VLWXUDmW5l0bxNPsNUkPm0PYjR/grMNiAl//i9iJ/R4oMDEsCqXhQmO7u9P8Y
 aKd36+lQhTsU7pkrFuHmix/5vV9tbj8nJQQc7BJqPSsf3mc4ujHZLoichvI3GjLEUA2xPsiAloO
 s+1x9BT6t+wGJoQ5A9lbI1a3XuWuspHZ850V8sSvmeLIt+je08pn18BiHPsjwt6LyA3gXTe6szb
 /Yiqh68Hjf4gzr3VeqyVRMh1Lfu3qskc8JGihCvJhWfsU6sDY5bKw2TaAAYVsoTrTzH/l3JliQQ
 20C0oeXE2ida1l4KM/R4E8+kmgc3p9twg/RdrGF6PQCAt6LJxFf1jAQfDSxMwRa5XZnvCpGpImx
 Mqau20TJZetVaG9V9TRH77gpW5jgTaI=
X-Received: by 2002:a05:600c:8884:b0:4bb:c9f8:adc with SMTP id
 5b1f17b1804b1-4bbc9f80be9mr84968175e9.1.1796137306000; 
 Tue, 01 Dec 2026 07:01:46 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88f148aasm412670985e9.0.2026.12.01.07.01.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:01:45 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 jose.exposito89@gmail.com, Jonathan Corbet <corbet@lwn.net>,
 Harry Wentland <harry.wentland@amd.com>,
 Lucas De Marchi <demarchi@kernel.org>,
 Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>,
 Randy Dunlap <rdunlap@infradead.org>,
 Nick Desaulniers <ndesaulniers@google.com>,
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>,
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>, sebastian.wick@redhat.com,
 victoria@system76.com, thomas.petazzoni@bootlin.com,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, llvm@lists.linux.dev
Subject: Re: [PATCH v7 09/43] Documentation: ABI: vkms: Add current VKMS ABI
 documentation
Date: Tue,  1 Dec 2026 16:01:32 +0100
Message-ID: <aw7hQYfQpZDqv2RR@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126-vkms-all-config-v7-9-21194cda2468@bootlin.com>
References: <20261126-vkms-all-config-v7-0-21194cda2468@bootlin.com>
 <20261126-vkms-all-config-v7-9-21194cda2468@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 12:28:52PM +0100, Louis Chauvet wrote:
> VKMS recently introduced a ConfigFS API to configure new devices.
> Add proper ABI documentation.
> 
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
> ---
>  Documentation/ABI/testing/configfs-vkms | 123 ++++++++++++++++++++++++++++++++
>  1 file changed, 123 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/configfs-vkms b/Documentation/ABI/testing/configfs-vkms
> new file mode 100644
> index 000000000000..26e7f81b5b7d
> --- /dev/null
> +++ b/Documentation/ABI/testing/configfs-vkms
> @@ -0,0 +1,123 @@
> +What:		/sys/kernel/config/vkms/
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +        This group contains sub-groups corresponding to created
> +	VKMS devices. Creating a device named "vkms" fails with
> +	-EINVAL: that name is reserved for the default device
> +	created by the create_default_dev module parameter.
> +
> +What:		/sys/kernel/config/vkms/<device>
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains sub-groups corresponding to the VKMS
> +	device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/connectors
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains sub-groups corresponding to the
> +	connectors of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/connectors/<connector>
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains attributes corresponding to the
> +	connector <connector> of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/status
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Connection status of the connector. Possible values:
> +	1 - connected, 2 - disconnected, 3 - unknown. Changing
> +	the status triggers a connector hotplug if the device is
> +	enabled.
> +
> +What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/possible_encoders
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains symbolic links to possible encoders
> +	for this connector.
> +
> +What:		/sys/kernel/config/vkms/<device>/crtcs
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains sub-groups corresponding to the
> +	CRTCs of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/crtcs/<crtc>
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains attributes corresponding to the
> +	CRTC <crtc> of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/crtcs/<crtc>/writeback
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Enable or disable writeback connector support for this
> +	CRTC. Value: 1 - enabled, 0 - disabled.
> +
> +What:		/sys/kernel/config/vkms/<device>/encoders
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains sub-groups corresponding to the
> +	encoders of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/encoders/<encoder>
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains attributes corresponding to the
> +	encoder <encoder> of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/encoders/<encoder>/possible_crtcs
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains symbolic links to possible CRTCs
> +	for this encoder.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains sub-groups corresponding to the
> +	planes of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains attributes corresponding to the
> +	plane <plane> of the VKMS device <device>.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>/type
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Plane type. Possible values: 0 - overlay, 1 - primary,
> +	2 - cursor.
> +
> +What:		/sys/kernel/config/vkms/<device>/planes/<plane>/possible_crtcs
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	This group contains symbolic links to possible CRTCs
> +	for this plane.
> +
> +What:		/sys/kernel/config/vkms/<device>/enabled
> +Date:		Nov 2025
> +Contact:	dri-devel@lists.freedesktop.org
> +Description:
> +	Enable or disable the VKMS device. Value: 1 - enabled,
> +	0 - disabled. Enabling validates the device configuration
> +	and fails with -EINVAL if it is invalid.
> 
> -- 
> 2.56.0
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
