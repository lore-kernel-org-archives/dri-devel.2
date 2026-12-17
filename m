Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25080606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k2bagN/r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 592C9112FB7;
	Thu, 17 Dec 2026 12:26:41 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 06F2F112FBE
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 12:26:34 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bd86ee2b3cso5477145e9.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 04:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797510393; x=1798115193; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/UKM9VwzFTjXoBLq2a8vSWUOGrVzo0mpSrz3Za8a65M=;
 b=k2bagN/r2U0XuZJcRVCkVVEXz1tLOH/D9kzMbSpdrmVAttrbjKzvdNeJ/rCqQcy6Ox
 cFZdUmzTvNy34KhVMgJqZf3tADpGfb3AS1VN1gBJOaLcQeTPoKnMQIfVHI4hyP76Rpda
 WvlajJrw02hCg3RGdrDwy3+ba97kLIibxbTrhKeGS4iAXT0tx14mBwlI+vfVGfXh9Mrm
 uKwgVAk2+yYUjv+Gox+abBiFQDxmIuv/7D3C1Gla1XVarRM/RHYhgba0jpLVYjJj6ErK
 p02bHA4dnY5kfWgbMmP+efRE5n3f4hQWm/hPLSCj3IJdcAPOtJIXQ+tCzTwGWf1itp88
 JkxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797510393; x=1798115193;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/UKM9VwzFTjXoBLq2a8vSWUOGrVzo0mpSrz3Za8a65M=;
 b=vP5zbVE28FLP7o6lA/5nSAI+NvI+460sKxHOoRhnobjGIxe+bjlj3Tk9TPYIVOd04S
 rQ3pkGppiUyTHIfolOKS/t31eMb5ruYhfv67BVen6CJvFSy7N4qu0K/DicteLQck9BTD
 3VOfflYrIYDpDXA/F4yTKDn5bhdInyvnV+37HGrPDYlppMC1LHuqB24tdpGchrRv3v2Y
 UhxaoFrLpH95/pJqDTWUYm4akC1FBsLDygZiZ4ucPOKQKUle358EvkOhbeJYO4SPJ37i
 r1R0ZJBsLu2G0X/vNrCW8JMM8PzZDht1cPtHYFo62WFDxpvoPYizEqttZ57mukW0O5GH
 N9Lw==
X-Forwarded-Encrypted: i=1;
 AL+hErEFhD6uu/lCUmGeLimHpogZEmwg3IEsLj1pZ6QAiKYgMN9ABwPl86EP/n9TQJ/ZRkrQ06Y0UGdZ7AA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEWtZBpt7IxGC//ihLGip0qn3EmK75qwZEOHuopvXTMYeorervV
 HRVDiKrL+7GapS3xxQloz7mHvfKiCBiXrF0IwSszH3eQOhWZ3Hr9iqgd
X-Gm-Gg: AZFdTZeARXBe/hD9pJkAMDS5p7c4+NF+2Z8wQYyEtDMH3b552KdzG0Tizyzht2/Lx5y
 EWKapEDKLpsdpHGChotPhMs0kQylFeUmNvmtWIGp0QR47P7dNMzcZL4Nwb2cugjxD00wiZ7KgZK
 xDXMR0DrVsYytnEqjknxPl9dsawu4e/hkf9G6ckmOCcwsrak7lPJ1lOZE/dNCY8n0/wkP6chUuV
 PuE68u30J1byYSWohRLNaH/Fm5/AxoEOA6UrjbxM9z8BYuskHvAOGZk8crvoEBc6P5JRoEdbRdV
 r/qKxAq128WroZ9K1OsMGy/3z0qu7qCryVR7hmIzxFHEu6m7KsM94rLwPUPrBOnLe9Gch+9DN4H
 Q37srTUfz8KjJYmQ0ka7arvtPkl0MM2QNdzugZeJlvVknlrQC+YnZmRHGRHmWPfHVHvjEjEBOSG
 huQSgt/EbaaFUjogsWmajV+7SzunJ/n4LBJ2g+ACGfma+7o9xv6rWLwfMUWPMlG+hJbQOCE303v
 U9RuSYFpSUZAVeZdOds9w+fZorwgy7AL0U0EjGu5Z8jbzBuR0E5JaplweJZBcARfkzMoqdrPmqn
 eU9xh1uoezLJ3uMe6nj0oLG+J6yFSAKtP3VrdtvGhVFTeoOCl0XdSQ==
X-Received: by 2002:a05:600c:384f:b0:4bb:6814:7391 with SMTP id
 5b1f17b1804b1-4bd9e116e16mr32399125e9.25.1797510392944; 
 Thu, 17 Dec 2026 04:26:32 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5bf52882sm12613559f8f.32.2026.12.17.04.26.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:26:32 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Mario Limonciello <superm1@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Alex Deucher <alexander.deucher@amd.com>,
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 Matthew Brost <matthew.brost@intel.com>,
 Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Zack Rusin <zack.rusin@broadcom.com>,
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 David Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Gurchetan Singh <gurchetansingh@chromium.org>,
 Chia-I Wu <olvaffe@gmail.com>, Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>,
 Melissa Wen <melissa.srw@gmail.com>, Min Ma <mamin506@gmail.com>,
 Lizhi Hou <lizhi.hou@amd.com>, Oded Gabbay <ogabbay@kernel.org>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
 Lijo Lazar <lijo.lazar@amd.com>, Ian Forbes <ian.forbes@broadcom.com>,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 virtualization@lists.linux.dev, spice-devel@lists.freedesktop.org,
 rust-for-linux@vger.kernel.org, nova-gpu@lists.linux.dev
Subject: Re: [PATCH v3 10/14] drm/vkms: report the device type
Date: Thu, 17 Dec 2026 13:26:14 +0100
Message-ID: <ayPU3gowgWOdwRrv@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216-amd-staging-drm-next-v3-10-d86f404866f2@kernel.org>
References: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org>
 <20261216-amd-staging-drm-next-v3-10-d86f404866f2@kernel.org>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 11:52:53PM -0600, Mario Limonciello wrote:
> Set the DRM device type via drm_dev_set_type() so that the generic
> dev_type sysfs attribute reports the device as virtual.
> 
> Signed-off-by: Mario Limonciello <superm1@kernel.org>
> ---
>  drivers/gpu/drm/vkms/vkms_drv.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
> index f851cef4ffa68..56984725a4e5f 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> @@ -201,6 +201,8 @@ int vkms_create(struct vkms_config *config)
>  
>  	vkms_config_register_debugfs(vkms_device);
>  
> +	drm_dev_set_type(&vkms_device->drm, DRM_DEV_TYPE_VIRTUAL);
> +
>  	ret = drm_dev_register(&vkms_device->drm, 0);
>  	if (ret)
>  		goto out_devres;
> 
> -- 
> 2.53.0
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
