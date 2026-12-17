Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDC9606A331
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W3y4S1JY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01B0D10E94E;
	Thu, 17 Dec 2026 10:17:50 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2086F10E94E
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:17:43 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4ec2a0d4014so271466f8f.3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 02:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797502661; x=1798107461; darn=lists.freedesktop.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
 b=W3y4S1JYdl186xwQs2gWb036qFOQEplHGQGE3yq6aZ3hIvfLDKVSq5m4L9Iy3DGRep
 2i7jERWiTqQreR67aMIqdC6htBQ+t/RNQk1KgdWOHfOqcAl13xYo08Q2Etg7b9s9STb0
 xA4bEwlo+QoJCF2I8KiFXEkm978USnkmDtnOC/vhmN6osBr6VHsi+QcY3GacgS2l7s9V
 aQSAl/+batKgpVy39H70mQzMhbBnk/NuYpjdb3AmmOrSu9MH12tPh6UWx/7mNSpXQXec
 47cSVCVNzbl0PkW3/vgZu2ZKxVKrvRb44P1XDuup1lYJ5csijXZifHYWiowzJijuxUbX
 c4Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797502661; x=1798107461;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
 b=Sl/GqBlFeD8JAShoJe4ZbPmkaz3zU+niRloIc7ZQc1iv9Uxo/aCIuuZiGnZqqPmMrC
 mz3YEqrQAtHid8/FprloNhcTOaIpm8WrTdhK+4IjeG4xTAlr9X85Naul9pB50BBLUyqp
 iIf/8ASo3M5sKfwUfjorqPQuvjf9fuHrJmd6HF7to++FzziqpbhRKIIeTvSnk7uPmznZ
 QeYDjdXBfLLQDDlzYCv1dCP9AbXq8Ngt0ou53cWvemwBF0iq0NlV1svBoNj2GoZqU4kr
 cOFVDqDUcM5hEGlLrb+A/R+TSZN1TK2x5MRQzvULlsAnL3+3TBte4JBUuYPX2t2bGd48
 Q3uQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEZMUBCZAhJZgQEcm8mgRImRi/+VRmafVtWfIz4ZSsE5nx40IG6Pb5uBkDiQ0ZC19TApVAbjwX/kyQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGGr0Wve25jtmV5zz/+kFbIgUsgUvDX6Fm6VsN/tBrG4iXpvHdY
 GgUSyM15nIuZRa4lYPUyikrJeMdTz1BHKwOQ5X84VO0ZXqSM7+PR3ynj
X-Gm-Gg: AZFdTZcgZZJ/hQ9kct4gt9YVRyZ44f4zhCEdvlhH8agOv5W56f5n87KOnB/K3WJ8MEm
 qUfh2X/jIgwYODmBqsdzXUH/PUK6fcTc/vtqJJhsSocn2pVwRYP2VUt7oDNnVqPUHyreD0j72Ke
 PuQOkHRuQoty09zS3Y1LVmdkt//gjVU6TfyScFRXbowxrF5jjo3Cq4jN8fTGLRtBXzG33aKP59n
 aRNLeHP43cneom7WJuccBAohiPpVOcwl1vZ11mayF+8bFfXMawp3X1qtAof2+EBsuqqsh27iF6c
 igQrRusK4Z/m+JrBSZw9z7uANd7GQwsDP2G8BfW3gcAbOsPXx8U+3xwzU9mOQGXahqtFLWdDYhx
 fF+sLQrs3shKC+XnDDDmU86XSObO1b/y+BCPKdvvE8x/6FKyN6yTsIOUsMzDctzYo5Z1T6UQ5qP
 I6d2zs4OSGwOrcU8kzeIJyc5w1qKuAUsG9x7afQoFxMFZ4ObuUvn/C6ierYIATb5ayCGD/aLxGG
 TJqx/4sCCUoZc80nc+PO2BX9x2pgmJ+yW3fsqB0+vhwptiMECLL55Vx4J81ptHL9XDhfKcgkBOc
 DobJ3KElzN0ZSgqr156jcV5gDMikFnGyT93iLA2j43r8bNJTdb0w57/bxkA5m9tN24DMv2Hpkkr
 wt64wrm2MEi64i0VlO1Y4CsmNGzpIG0tFrPV0cABn/QeNMeiXIrAQHlqSvao//4C9FDY5CUu5AB
 jDXeTsfporJwHI0w==
X-Received: by 2002:a05:6000:310a:b0:4e1:934c:e029 with SMTP id
 ffacd0b85a97d-4ec1de5bea1mr2425916f8f.30.1797502660830; 
 Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e7f7sm11681823f8f.9.2026.12.17.02.17.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Date: Thu, 17 Dec 2026 13:17:36 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
 dave.jiang@intel.com, alison.schofield@intel.com,
 vishal.l.verma@intel.com, djbw@kernel.org,
 karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
 ogabbay@kernel.org, yangxingui@huawei.com,
 James.Bottomley@hansenpartnership.com, mkp@kernel.org,
 jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
 carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
 qat-linux@intel.com, dmaengine@vger.kernel.org,
 linux-media@vger.kernel.org, netdev@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
 linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
 linux-staging@lists.linux.dev, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
 newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
 kobak@nvidia.com
Subject: Re: [PATCH v4 0/7] PCI: Guard device accesses during reset recovery
Message-ID: <ayO2wGVKedL8oW7a@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>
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

On Thu, Dec 17, 2026 at 05:16:10PM +0800, Richard Cheng wrote:
> PCI state restoration may proceed even when a device is inaccessible.
> Accessing the device in that state can cause additional errors,
> including Downstream Port Containment (DPC), as observed during
> MSI-X table restoration.
> 
> A PCI device may become inaccessible at any time for various reasons,
> including surprise removal, power failure or DPC. Therefore, checking
> device accessibility is inherently racy and can only be done on a
> best-effort basis.
> 
> Reset and state restoration can fail independently. This series handles
> the case for restoration failure, while leaving the reset part unchanged.
> 
> This patch series guards the restoration of PCI device state with
> accessibility check and propagate the result so callers can decide
> how to handle the situtiation by themselves.
> 
> The series is categorized in the following way:
> 
> Patch 1~2: Report inaccessible device and propagate the result
>            to the caller of restoration operation.
> Patch 3: Pass restoration result to reset_done() and modify
>          the drivers without changing their behavior.
> Patch 4~7: Modify the driver that will affect their original behavior
>            due to inaccessible device.
> 

Part way through reviewing these commits, I realized that maybe the
cover letter explains the motivation and it does...  I guess it's fine.
What's the story with the MSI-X table restoration?  That one mention
that something occured is the only description we have of the bug...

regards,
dan carpenter

