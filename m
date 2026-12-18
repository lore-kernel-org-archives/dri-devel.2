Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA889606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BmbxL4jR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 189F5113790;
	Fri, 18 Dec 2026 14:59:08 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A7C9113790
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:59:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797605940;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=9E1/qDpUCfeAoZ2MCtmOFFf2FwNWhS+bdcBDr+XlXXM=;
 b=BmbxL4jRXxHH/1RZ7tbymzVIM98RKadAvj9vP+HJFyQ/1/sRGNzX1X0ZU8pPS6w/ce80Ms
 IWqvKtguIlkDBIv3aF4/a7VMQqHPuf/zaoKYcS/V41I0meXXFv89bHGXPkts4JJ5AhYz1C
 I9CrvUGY8fedO1wrcQ0SdX01is5GuJ8=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-528-vQ_TJJVBN0ywHTopPxaM8Q-1; Fri, 18 Dec 2026 14:58:58 +0000
X-MC-Unique: vQ_TJJVBN0ywHTopPxaM8Q-1
X-Mimecast-MFC-AGG-ID: vQ_TJJVBN0ywHTopPxaM8Q_1797605936
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4ed53c7adf3so683203f8f.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 06:58:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797605936; x=1798210736;
 h=content-transfer-encoding:content-type:in-reply-to:references
 :subject:to:from:user-agent:mime-version:date:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9E1/qDpUCfeAoZ2MCtmOFFf2FwNWhS+bdcBDr+XlXXM=;
 b=PiCHEDCUskgXuWZv6MZY2hef4Qino71wfYjqQJJ+EtjCSqGy4LGsciYtzwJD2Ok0iu
 xzR1zm84Aws6pRkCtnv0v/1TVlQvmXcsBFakqVybw0hSLAQih2w73nl1HnYVfuFerZqw
 pfybLQVwLzNxvW8+wRdAxo4LYmqQbUzPty1U5jGWZyGRZkrlLnpJ4k1GF3BtcNFz7nBb
 FNuUx7uckGiEXToudY9nOoswfJ2N3jebFDg1jeY6XJHgiHZik6PShbh7ebDjFWRKwDQP
 ONT31qrx2eiLliR5tDSxbWZVyhxFmCqu4b1UfW2ZQEQTfxqoaBbSGSkrHFCRsTAjVI/7
 QzKQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHMuIKm6fgVZ4UtW4TiZRYMw8UaQBAcu307U2Rximznl6QKoyZ2fD0ZyqAlI+Ow241v28oHAd+MuSc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHZlN7V8DlGDt5YRAqJPVCKTY3z7pjjHvkQkAhfc1CBroOa0lSP
 RsrnZTQg1KhT4eJ6FhCCf7W9ab1a7EPxmcJmRWA4HTAZeGjrEKxEJzr5UeZfMMXGk79VIz95uL0
 Zqf7btEew3tsgHZtcyHdKCo3SkPMfrbU6zIYvZ79AfYVVUlGC1ajmpdwbbZZKg7xcec9NUg==
X-Gm-Gg: AZFdTZcYyplF+drcLyER/YOFGb8ZlgRljdVA/J/UJLJdZmRABAov09iJp/2nipmHxrU
 XUajL8v9g/08I3ne3yAl+Kz4NgKL1giIWATnENSBgbfiEGpTPSrID0XRsYvXheb+REunuJt3zwL
 ymDEiBTrIJEc3CkvP44pAXFRL/a6EAJkcKfMypjUe8dOpYLSO7/Q90FjXMHB9hBtuaGXb7zpOWK
 CiqPRys3E95HqEUcxNkkK7KgFsaYMtm3prpluhhMJBQKNd/dawBpnJFnD/PJ5jXIfjhf2ZSg4DF
 AgWo/OISLGHmDKSTgtg18+NSXXLYyF9qIQY5PHDkn5n/o4EVbSlkyDTlM/sWWsNXsGlFZZDL2r1
 xY79dkugTmK4X2+lID9cuZ+pTUqf5S7S+QJLmhEctdZ5osQg0VL+KFBYTOy7h2MeOxxd6sA1hSz
 HSnJ06Hf++FP3FjnVd1O5x2eUSB41sY7UXNU/l7JPwE+496gWjrxNwWqcQDXXF8I1CTTx3wzXiO
 q2bpfuPkGHoSsaQcTYfvDp3hmLu+T1xHdWvJ59tSZmUSOECOoNcMBL76ehHcPzrQYw=
X-Received: by 2002:a05:600c:1d06:b0:4bb:6a5a:7839 with SMTP id
 5b1f17b1804b1-4bd9e0e00bfmr109703645e9.34.1797605935709; 
 Fri, 18 Dec 2026 06:58:55 -0800 (PST)
X-Received: by 2002:a05:600c:1d06:b0:4bb:6a5a:7839 with SMTP id
 5b1f17b1804b1-4bd9e0e00bfmr109703335e9.34.1797605935385; 
 Fri, 18 Dec 2026 06:58:55 -0800 (PST)
Received: from [192.168.1.100] ([31.221.225.254])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46af74bsm39530285e9.2.2026.12.18.06.58.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 06:58:55 -0800 (PST)
Message-ID: <afd7a230-05fc-4ffc-9fc0-c5c0b8f6ca75@redhat.com>
Date: Fri, 18 Dec 2026 15:58:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: ipedrosa@redhat.com
To: sashiko-reviews@lists.linux.dev, sashiko-bot@kernel.org,
 dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/imagination: Add IMG BXE-2-32 as EXPERIMENTAL
References: <20261218-b4-powervr-rogue-experimental-v1-1-9139831c19e9@redhat.com>
 <sashiko-outbox-277330@kernel.org>
In-Reply-To: <sashiko-outbox-277330@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: k-3JejqIxr-0LdB8aINswE0Q_ykj1QaSBUmDs_cXT8o_1797605936
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18/12/26 11:33, sashiko-bot@kernel.org wrote:
> When exp_hw_support is enabled, pvr_request_firmware() requests
> powervr/rogue_36.29.52.182_v1.fw via pvr_build_firmware_filename(). Every
> other BVNC listed in pvr_gpu_support_level() has a matching
> MODULE_FIRMWARE() entry in pvr_drv.c.
> 
> Without it, modinfo omits the firmware path, so initramfs generators will
> not bundle the blob and probing from an initramfs fails in
> pvr_request_firmware() with -ENOENT.

You're absolutely right, I've added the missing MODULE_FIRMWARE declaration for the BXE-2-32 GPU (36.29.52.182) to pvr_drv.c. The updated patch now includes:

MODULE_FIRMWARE("powervr/rogue_36.29.52.182_v1.fw");

I'll include this in the next revision of the patch series.
