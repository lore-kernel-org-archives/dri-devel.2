Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06900606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6UGvEeK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21EB710EA21;
	Wed, 23 Dec 2026 08:47:05 +0000 (UTC)
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com
 [209.85.215.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE9E410E491
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 10:27:00 +0000 (UTC)
Received: by mail-pg1-f176.google.com with SMTP id
 41be03b00d2f7-cd62c570b5dso399333a12.2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 02:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797935220; x=1798540020; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VwxGFAnngXZ8gp/mlx72aIXijlIdV+j7PRgdl72y92k=;
 b=q6UGvEeKvnn1tpTQk3ancbDyqxKkGIX2Dg4xxoGcnetk4qAuEIshPruAMD1a2qgvV2
 1/GNhmUXiaYuwqVNIS1T7eBtadXCbvNcxQlNiHoPLNGexVls0X+rX1XpwXz4j9todOXi
 L30wMiQOPiQ2aul0dtb5/eFXrtY4ux/ZO23HDJ8aTa21qqorixIGs07MetkA/W9dfuBW
 ulrq37UqPYmKTp1Dg8H+OYLMnVd0iwrTSl5R0VVrbiggbWRRGzCaKDxl6fFm5uahuYoM
 gUGIhEp2D8uM1H8RyYHcx20lNr7jagcgFvo0DgiNgsk/iydgSdII3pmCt6rJQSRYKmH0
 /Ujw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797935220; x=1798540020;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VwxGFAnngXZ8gp/mlx72aIXijlIdV+j7PRgdl72y92k=;
 b=S97MhchVN9Np/Id7v4/gmEVx7fRWQqzgN859+3rHA8eel1G6zZYSEslfeS5VkcnQxI
 LC3HwMXx6k4Ic9yATk7Q/HWsBBr0XHuTvFceOFvULZoLRM0A9vUvBm8aGTo5HZL/2nqs
 k3oVOUus2XGuRNVlXFKvuJNSGFbf9nOrFbjvYE9S0jIyN81q0D+6oQjIKLCvJXbA81u0
 0FqI9Bqldcal8/NJxGcd55mX2KhiHTctgydjp725pLrXaY7dlyxHHINVCuJzB8iFigxg
 pqW5SFRuDqqlzlZs6D2C+rjLOSuhUMTn+ZoROk/2s4hoCxB+Zdg/ZKE33OfGhb86qn7D
 BN3A==
X-Forwarded-Encrypted: i=1;
 AL+hErHBfhzYcHLLwndWMe8IEx22U41Zaya7wL8vMByaS/2ChHPQqAQKor9N2K9LYSbdXvNjPLZ4wD59HLs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFEl5qJDzJjp1p0prL5xqg27Fic7o24yAochkitd0D6rjStzKZQ
 2EJvzZBduhKS2VvW5gKAankVDLCufWzopEFIoB+i9UFG13gNVImz/RzO
X-Gm-Gg: AZFdTZfQ+t3M84j7MNOJSY6KWkOVRuf0jXyC8XMrWBhac8oh7nUTCKBNX670vYkflts
 QZfxsKLnc2f99AvkV44EqQ6lzJSK1m7Jy+srcSHEf9+JjR+kFaPdTI1c00MLh3WaeMEm/7P4nqe
 N/kToWO2z/bjpCP6cSA7OTMcIhmU2lUSIyoteThsYx/Nq5VVzXmcOcWlq/4pnA+0nI/H/fXvrn/
 8vVOjL6uTdGEANHGT/aKHiEe5Dz4pIBPYNKs25s8P7Lz1UNHv7jsEGda7GFoyC5wJ722DVT07nZ
 TpnOYz5m/CcPJxuGYqESuzr17Z7wtsWJJKjCxtvLc13X/5KbgoHN2ACobj3vUCKN20bDgY2orGS
 PrOq/vmGbSj14oTqgZjBcKpeXmoS5hVcaHJ0IurHhGZTXm1J5k/kxFmta3ZKaJ6eVUBKdP5scI3
 XXQ54yGANGs7vBj0j3VviooadO+t6egI7SNnDdKfvKs3AhjiZMwjTVoyH4ufHUzaW+wiRv8jcsP
 kPgk6sguVVa2hTy0EPRbblW/0PqqXNu3xR+EEfr5HfI09/e+QmDNIKV4zNKtMoppUNifQHwe6kI
 kVOUIGeC+wjWLCQi4zaSE6xlXcjSNkaQpPdAjyeLLbAoAKEBBv3SDyyMDE8KeVJUTMwo/MSYDQN
 wdJa2cEs/XyGRAfneRjycA1DcgvN9OztlExfdeMIYDKuvj+LnVGoHIQsWqoNeAnbjqaca2Aj8Wj
 sJG/90RtRA5iRE5qzX55WG5GBqEp0pV/Iougrb
X-Received: by 2002:a17:90b:1a8a:b0:3bb:69ab:a574 with SMTP id
 98e67ed59e1d1-3bbbb4a1e3dmr1544342a91.34.1797935220105; 
 Tue, 22 Dec 2026 02:27:00 -0800 (PST)
Received: from steven-studio-System-Product-Name.tailb2763c.ts.net
 (2001-b011-7013-36f9-fba4-9cbe-6a44-b2c7.dynamic-ip6.hinet.net.
 [2001:b011:7013:36f9:fba4:9cbe:6a44:b2c7])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d12a24bsm8252900a12.5.2026.12.22.02.26.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 02:26:59 -0800 (PST)
From: steven-studio <stevenyu.supreme@gmail.com>
To: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch
Cc: imre.deak@intel.com, dri-devel@lists.freedesktop.org,
 stevenyu.supreme@gmail.com
Subject: Re: [PATCH] drm/tests: connector: Don't tear down the dynamic
 connector twice
Date: Tue, 22 Dec 2026 18:26:55 +0800
Message-ID: <20261222102655.1642560-1-stevenyu.supreme@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213080032.680640-1-stevenyu.supreme@gmail.com>
References: <20261213080032.680640-1-stevenyu.supreme@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi maintainers,

Gentle ping on this patch. Please let me know if any changes are needed.

Thanks,
Che-Wei
