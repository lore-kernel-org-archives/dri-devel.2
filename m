Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D56FD606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 02:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bnwfj0ru
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 482B410EAAB;
	Tue, 22 Dec 2026 02:26:25 +0000 (UTC)
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com
 [74.125.82.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF6B210E439
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 02:26:15 +0000 (UTC)
Received: by mail-dy1-f171.google.com with SMTP id
 5a478bee46e88-38ada185210so34272eec.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 18:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797906375; x=1798511175; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Os6jo43sIwTlUW/W7tj2KrrYJRPmU3y2bd1EKe3GGvw=;
 b=bnwfj0ru/Cc6Mahv02D379zDdEnJY59ptozYl7eKw2yw5N6HUhIy69PhNectkTp3WD
 H4Jx5l2Slod2BnHaiwrsK1sX8wlPxrl1HNJOtqjga2/dJp4MfLrHGw2clh5ZN0j/AwMk
 gr/w6uW7ehh+HD6W+VwMJMkbuSbgBXXjUXV4QjPYMDBe42lFgVD7AX+vJuHssO+7N1Gh
 6izn/TprUqF4LVxBnToc/sXNkIlNHxhX6ZQjbRcKBZLPpo5SjBQnK0/vGxpPAK64DbNP
 Maf8TOoLRsltEBKN2dy0ZGmkDErvpPFAGSdNcNRy2n209LDr7WUDcvNVhM/fsjh4M7Hm
 hFyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797906375; x=1798511175;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Os6jo43sIwTlUW/W7tj2KrrYJRPmU3y2bd1EKe3GGvw=;
 b=GcDyXmtWGPfaFl6i2NAJhbCGQjsPQHA/Wz422NSsTlBgwfcehtJE5j/e52IJpNlVxa
 hM+mui5DXTREdq4VeLMM4oHAn0420hY/Jcs9C4FTJ0EIijcyR7tcqdGZTpA4k2Bx/bNW
 DeL/uEf95qic2hAOY11+IkIX8RHYOYMiHw5IYcAVuiJ06+V4TnNzxU1bGfuAACBcfGzY
 fCSeS/6ejK15/+JwZye+PBzd88pkFJ+xb2zrdZQIyjVPejO5OxsRLzBQrazWwYXaHrnt
 4TYRyv3AdYvVZZiaRJ3KAOuhZAWdo47cz1b9HEtc8OD7+GzPsCfV+PtBz1sI+uTBS+/p
 eFnA==
X-Forwarded-Encrypted: i=1;
 AL+hErF7H3LGaAU/HuQCziEXcJRo9hiRBWj3AFHFh6FA2DCcX4+vz3z7YtyZXwAT+Inut1azx+jqgHa0Lcg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uECeoczsfD6uIAgy0amDho0yOXZXEtykWvhwbQbfwjfyGLL0xsd
 FHodJCHVVBeqvO2vL5waHxTi4iyY+15kAKju/9rjIrDarQmENV54USkW
X-Gm-Gg: AZFdTZdo2tO/44DLAY7LN6+He+fCuo+BGg+Kym4mjGoqX0EXfhJyS85s926vITZlNjX
 5XeaItAVuEF64LB5E0XZXfMZmXJKSUiH+I3mNC3mZluzlxu14vArsyBRkH4HeIa7U3LPAH8+3Qx
 2DwADNMHGlWzQw7++uiwNAAOTxLblOIlBFs42tGP4dSPfgh7EjD1Ac0RkblhaLEn2mDG1zNUwX3
 F2/CgT2aJSwZUAabVzdO1I85nNB9GESlZwby5R7pUuMv+wgHqx9KgKBK9tOeSW1gCa6I5VoVebr
 PwfEmRUo0c+DYwU0L5XAUBSxpT6rJrDlUTSpiGfWHx4+hOBFYX9RTwhM1kwSFMgkjEp0wnO4NkU
 wKJpRsfJSeocQyp4typ1wQqrq2hgs0d24RC65VH5uXoWYZupzr9DubRBOmp/DgRk4T4trglYK3I
 sf29WLO/H9tAElu6QDDKDVRdHQjeGYfQ9x/VQlEF9pLphRjwZ/2ZhwLHHeHdzOV2TbHMTGoSy9Y
 m+Wlh3YtvvlDepUA+WO0Cp7ADpNecn2JK+7eUXN6RYWPY/POKLuf8ZWkE1U3kL2xW8koJ4oGD4r
 /HtOD8N1CZvqsqR85kvGQfV+tz45cOvz
X-Received: by 2002:a05:7300:434b:b0:38a:7b8c:f0ca with SMTP id
 5a478bee46e88-38b277ec1d9mr966489eec.1.1797906375015; 
 Mon, 21 Dec 2026 18:26:15 -0800 (PST)
Received: from localhost.localdomain ([2602:f656:3::4d1])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a337c55sm28916438eec.10.2026.12.21.18.26.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 18:26:14 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Min Ma <mamin506@gmail.com>, Lizhi Hou <lizhi.hou@amd.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/amdxdna: validate element_size in
 amdxdna_drm_get_bo_usage()
Date: Tue, 22 Dec 2026 10:26:13 +0800
Message-ID: <179790637350.778303.16939570609777305900@gmail.com>
In-Reply-To: <20261212065048.366739-1-wirsbf@gmail.com>
References: <20261212065048.366739-1-wirsbf@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Min, Lizhi, Oded,

Gentle ping on this patch. Please let me know if any changes or
further feedback are needed.

Thanks,
Li Sheng
