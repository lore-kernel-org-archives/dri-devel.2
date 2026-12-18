Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8D6606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g1gdL0sj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD1ED10F235;
	Fri, 18 Dec 2026 19:17:35 +0000 (UTC)
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com
 [209.85.160.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DB381139FE
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:17:22 +0000 (UTC)
Received: by mail-qt1-f182.google.com with SMTP id
 d75a77b69052e-55f19d45cf4so25721111cf.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:17:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621441; cv=none;
 d=google.com; s=arc-20260327;
 b=VxicL42A2/7EXKu+o5IbIvNoqjo8N5EjYyqGt4srjHXiowWguHTwYGdAANGSF05Zpy
 rciJdXWucfpNHjTZkgiAu5RUahkrX+DvVvEzuMA4f9f5LDYGy/U9tmRMNb7xJd+OxzCI
 Cg7Vck9WG8sIxKdgwiwAnlDSlZ6kg49Y2UgomjhGts0GZwNHn6JNrmeFPKds6ptsRLNr
 8EhMOgXCVrK9GSVnybe4qKl32dW71t12/9OiEHZjCupekSHjLcef9NmUzIib17xQj72X
 e7xg8bD3K4JR+bXZUWvyJSVX5hAGFeHcy/RFQL+n/bl7u350X2T05Y2K5oBWTw8lZPzs
 RT+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=2d5eSxbQTAr4+Ml4pqOk3dmqgPhDBk4xlV5+ZUmWa1U=;
 fh=PVnlVtCQPBuOETm06Wq494yK/0ZGqR4GRXH+DuKDB+U=;
 b=qsZxVu9pclZBz+oFfdc6URrkEZT1BkcSlw9ePpP8oqICMX9Erx4j2zxXBdsuQD5PSr
 VY8ZfqcAkT7WsJbDHF0d356m06r7DWQT3vKZzc+SyQs7++5NpTRkG20JWud7w7NKtYCx
 zAi68vnNUcKbARsCAEk+LrcEkBOLQLWkKA/br6Y1rsL1+ycZzenktIW/sR9EpvjBEoXa
 GstZRVcCQXqONqYIWD9hhh9dfyyjl/Z7+ZwZsV8FKzZb8fAS7cRZjs9OJjbEKfnWkMeh
 A0YBKoyQzFlDdb7COL/hxRPQ8TldYZKquGwAGDHqk8UzyD81Cdu5lYuwAYWcOCPi9/8O
 txYw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621441; x=1798226241;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2d5eSxbQTAr4+Ml4pqOk3dmqgPhDBk4xlV5+ZUmWa1U=;
 b=g1gdL0sjTH8ilgsyUuAbF0Km1f8WgBDUqsozzpz0rtuyiMpEXkgXs0+Zn9nrR3pt9A
 01PFe0ecNKH5vSfQacVZexV6tjGZhkPu3U8v6NzVIL9Bx//mCywoFWsIgf/P4iJV4ike
 ITBHpcjPFckXcIAL4Y7IZq7ojNmoT2EJUcKoPBluvf6xDg6BMO984aaBtPw2Xyn70kBf
 LeKKwF+h5ygkXw4pNIb5ayiZcwExu6oHRrXD7GY1/IQ3FBHvrb7Ufw/VyaId67/O1rcu
 M1l9F2/Z7MRonGr7GrAPaLU2ckWD2ZjhOQNW2Z7pMhT38tfjKlfj730UzfaczbFQrNsB
 EFpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621441; x=1798226241;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=2d5eSxbQTAr4+Ml4pqOk3dmqgPhDBk4xlV5+ZUmWa1U=;
 b=ru+ZMiDvTX77Giei7az9mZLocCN78W8jRq8J4qSFD58OYma6Fk9BCv+O8LdOiD15J6
 dI8aUMjWicCPBySvZXDJqYqdeuRiEeuuy1uT6bB/BRvadoX5h9LsJ7+kxtoIsMiR9pAQ
 rGlpZp+2a7pOxpBNbDTWDwOObyPp+DYGu5hVHMnlDPURVWA4RYYgPhgzLO4lg8bJZjBW
 LXpMytCeuYjq0IRW+jd6XgsK8DVcaz5Yy9C97nzjDlgbjE6yBWQdOnohEqCJX0Ws+UG1
 NeTag0xBj1BNxX2BWzc/6f/LWRw+9+Yg6DWwTxShmeJQ3Uz3boqhzhE7U9Vhf10SO/HR
 Ibaw==
X-Forwarded-Encrypted: i=1;
 AL+hErGj3ejfeQmpohqhQowYimDRhl8oddONINDYLdt6eju3vMneusckHaQRfaLEhBEltqPoFzSE8WgsZs0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHzKKnJ1SuKanNihqkJwDavvYzTtcWN80UdyP76zjw/567JmfuK
 P72rUiBWIiEUMp+WsmhoPozEoaWCRVDNMS3/VGj6UN4h33DS0MoBo0++74zRrSYd2ZzZ65jzRWG
 1Nh5b9/Lwl6jxFayn+Qwzvyxa+XCb95mVh1YJIkIZ
X-Gm-Gg: AZFdTZdkYzkRBTFU3IbeMmLrE5pbSCr03MPiPt8u/32u8EOrzRpCImjQw4kZkIetoAb
 0vxvsmqZ5FO7zBmkPB/LWDBKM3WLXww0ps9obwi696jepii+W8kILVMNMRTXCTszgLdGnir6xCo
 gwwr4+80F+yOwwKGZ2VvzdONXNEnbaUiwA+Yi4sndZMIcOKtQoVyBx8ytqUUFx1UzX2wg2fCEmK
 r+FgDqxtwM2HfKeqWbLH0zTLXlOEUq4yrT+qg7wwrW27HwUD0wmE2LxN+zRcX8QQ/d0r/f0B61o
 WgkCC5jZ4ZnDur4UKKlXGYHJQo6d5vWICYeuAvJp6kI0c+K9MKFp1GkDHhlygsyvsSsTKpMA35A
 FJUYLR0H3M/NmLYOCFGiiPLpfGxQKamthICGTFOqva4HBdT5J399996bIcoQ/WHHb92/1v6/JXO
 he0k19y1W3UA==
X-Received: by 2002:ac8:5f13:0:b0:55e:c53e:6b5f with SMTP id
 d75a77b69052e-5605d00bca7mr56817901cf.27.1797621439874; Fri, 18 Dec 2026
 11:17:19 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:19 -0800
In-Reply-To: <20261218-vkms-all-config-v8-23-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-23-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:17:19 -0800
X-Gm-Features: Aa3M54oM9WVlF0Q2-69B76p_n-dQK-3kSkfnxhVEdy_LzbJCvablx1UWuCAPKJc
Message-ID: <CAC0gqY5w26d4-O52TYbWWagEW+hC0WaQSJ9k=ssbjTM4f8yPNg@mail.gmail.com>
Subject: Re: [PATCH v8 23/42] drm/vkms: Introduce config for plane format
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

On Fri, Dec 18, 2026 at 19:28:12 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +			show_formats(m, vkms_config_plane_get_supported_formats(plane_cfg),
> +				     vkms_config_plane_get_supported_formats_count(plane_cfg));
> ...
> +	u32 *new_ptr = krealloc_array(plane_cfg->supported_formats,
> +				      plane_cfg->supported_formats_count + 1,
> +				      sizeof(*plane_cfg->supported_formats), GFP_KERNEL);
> ...
> +void vkms_config_plane_remove_all_formats(struct vkms_config_plane *plane_cfg)
> +{
> +	plane_cfg->supported_formats_count = 0;
> +	kfree(plane_cfg->supported_formats);
> +	plane_cfg->supported_formats = NULL;
> +}

vkms_config_show() reads `supported_formats` and `supported_formats_count`
under RCU without taking config->lock, while add_format(),
add_all_formats(), and remove_all_formats() reallocate or kfree() the
array immediately under config->lock. A concurrent debugfs read can hit a
use-after-free or observe a mismatched pointer/count pair. (The snapshot
model removes this race altogether; if keeping RCU, this would need an
RCU-published immutable wrapper freed via kfree_rcu().)

Other items in this patch:
- vkms_formats[] in upstream linux-next no longer has DRM_FORMAT_RGB332 or
  DRM_FORMAT_BGR233, so the vkms_plane.c hunk fails to apply on rebase.
- In vkms_config_plane_remove_format(), adding `break;` after moving the
  last element into slot `i` avoids scanning the rest of the array.
- Please add KUnit coverage for add_format, remove_format,
  add_all_formats, remove_all_formats, duplicates, invalid fourccs, and
  empty-list validation.

Nits:
- Add `const` to vkms_config_plane_get_supported_formats_count().
- Change "too much formats" to "too many formats".
- Drop the stray "by VKMS" line in vkms_config_plane_add_all_formats()'s
  kerneldoc.

Thanks,
Mark
