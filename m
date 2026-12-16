Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D09606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=fIb2kAFg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B18210E982;
	Wed, 16 Dec 2026 15:08:45 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7EF910E982;
 Wed, 16 Dec 2026 15:08:38 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BG7aGmb2770310; Wed, 16 Dec 2026 15:08:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=+
 WO8uAY0R3B54UXFQ+o3GXe8Sj4gFBdGBoS/EDacUXI=; b=fIb2kAFgEuDQXzDQB
 wfvz3248dEW9LbR+FHbDussKUrNjUK0vfy9tMxGHiNh1GMCIJ7YZk3MXa/aQKcYM
 WhYcyiBJ1F6CT307SHwmYgvhNRyqf3499xG3NqDMlH4UCxnazKS/XA5e05kvDy5D
 /vpQHWYGJyIA6OMiYykFzvlq4do7QMkognEi0DDE92znfYPd96hsWrFdiFcfXZSX
 EA+w+PPZ/cQK/E0AynkU1+neinLPQmI7hE+EIexZKlPsXdYVB68vBzsdDsek2FZP
 Jbnek+e6tAPObPG6RA5dgMbfdtCTT3+aXmPvqAYpUzctEh53cOJXONe2yBlZnDas
 QTtuw==
Received: from hhmail02.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jgwdwkc97-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Wed, 16 Dec 2026 15:08:19 +0000 (GMT)
Received: from NP-A-BELLE.kl.imgtec.org (172.25.10.242) by
 HHMAIL02.hh.imgtec.org (10.100.10.20) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 15:08:17 +0000
From: Alessio Belle <alessio.belle@imgtec.com>
To: Luigi Santivetti <luigi.santivetti@imgtec.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Paul Walmsley <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>,
 Guillaume La Roque <glaroque@baylibre.com>
CC: Gyeyoung Baek <gye976@gmail.com>, <imagination@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <linux-riscv@lists.infradead.org>
In-Reply-To: <20261125-pvr-gem-drop-zeroing-v2-1-8453a6e01e81@baylibre.com>
References: <20261125-pvr-gem-drop-zeroing-v2-1-8453a6e01e81@baylibre.com>
Subject: Re: [PATCH v2] drm/imagination: drop redundant zeroing of new GEM
 objects
Message-ID: <179743369783.141607.13352096805679072977.b4-ty@b4>
Date: Wed, 16 Dec 2026 15:08:17 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=W6+txhWk c=1 sm=1 tr=0 ts=6b22a963 cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=Ba4RP3YKyh8A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=pNoLQk9gU4ibu_U1mgEA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: dpbtBfbnjG4rlqp0PaGpg3jN8mowgeLo
X-Proofpoint-GUID: dpbtBfbnjG4rlqp0PaGpg3jN8mowgeLo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MCBTYWx0ZWRfX+hD7H/OdZ9wi
 /v1BaNrjtuW7UPKBNI9ECjDj77UVcdJNHOPcvQQkA+Mnv8dUNmBbfioxSdzP1PEJTSIB4/ZKXz8
 hfvsefry8qZgWvRP5iD6rz2QpAKMUXwtb9pn5m5MfBSxBEtsKI1hvXf85qIem6iBJQ+iNc7e0A4
 D0eHygkH4vcJwcgcB4zCL/ltUAsG1X3yFmUlnGyjXIFhrkLDnIKP1usSz/xHGbWLjh5uQIGh+RU
 7UmttIXS0XzB4e/UuaY8gR9stsyh9502NpuvkjFGj57yoektYMTCkrN/AkfJDTtuR7tCzSU/GIQ
 elY+qv61u3SXO100WViigh+OE6VIHtgK6TvDGPnI+7Cy576TncGZl2F6kcsjbKBIj0+ssj+g3RE
 frANUVZjTA95KYWDbn3lfjucqy/MA/rt+N86iG6SUE/TOezTo15ded/xkR9k8g82tW8v0gnZ3E4
 X1oy7AeudVV/STxKRdg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MCBTYWx0ZWRfX3pIiwJ/cws86
 bJPAuor6ewQ1u+tp5wS/LATgQpKbqo1cXIT39Z3z7P4BPeCHabxj5f9CjBwvF2YwC3qm4mZvW+A
 XAzAXl1YRmGmH1USits/bviwYCIXntE=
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 18:41:21 +0100, Guillaume La Roque wrote:
> pvr_gem_object_create() clears every new object through a CPU mapping
> so that userspace never sees data left by a previous owner of the
> pages [1]. Those pages are already zeroed by shmem.
> 
> Each object is backed by a new shmem file, for which
> __shmem_file_setup() only sets the size, and its pages are allocated
> through:
> 
> [...]

Applied to drm-misc-next, thanks!

[1/1] drm/imagination: drop redundant zeroing of new GEM objects
      commit: 3e35b724b6b352cc8c251014306ed73a968f38f4

Best regards,
-- 
Alessio Belle <alessio.belle@imgtec.com>

