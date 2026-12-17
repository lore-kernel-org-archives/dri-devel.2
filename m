Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD75606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xaT8p+Cs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5895D10ED1A;
	Thu, 17 Dec 2026 10:05:35 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A46A3112EC3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:05:29 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-49412eb1474so332095f8f.3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 02:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797501928; x=1798106728; darn=lists.freedesktop.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
 b=xaT8p+CsgA6LLcT6hgvjsz93KNfqCsfoDavgyAfoAEtXFejZrTW1/KyiUMENQY4a5X
 mA9k+S9g2F4+DHgqQCz6+5lgeDmxKvxxzHhxwIoiHlxV6ngtEbuG9c0adhryBxgw6zne
 lOo0i/YSzv9UWIG127JO6gk1vjV7GbiCT8BJtqiWPVn8ixPcIM0F1yZOer3V2x/RBnlR
 iUvQ/OSwoOJaSPTsMXfgwc0SsCr9iZ8Y7OOEL8AK+BNGZ0nKppxL6111wjkxHUbo58K5
 Dquk8aiVSYyljkRJgnuW/DKjQfBG6m/6TvZ+K9OGnTk1uZbzqB9ZEl1PQrLF5LkLQY7a
 C9hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797501928; x=1798106728;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
 b=yb/3KIojS8TDkbPreuhAlAH0JUytEl39QFnTKa27kmWsu1PaJ+1ajiZVz1y0MChAoM
 KIxQwanl9QpbIul/E9DtiF4Fs957H2s2p0A4ng5Fqs5mORfLDPu88rMj4fXEjG3igkhs
 TPYhq6G/3OxIyC9WA3dZihLjWWsSAtQ77Fv3+Wo/1mjbE0UAIui4qnzVRcDH48CGbgK1
 urql4Ge5DNycCxmM4ffvfOkXt626dBAsIRnthzLGAi1g3VBsF0AmOqbExUY+Wdbon33p
 nSXPoNvDwABYGCttQNTwlSAOkuVKRXziOr3Ka77swRzUbhxmqh5XzcddNz9BhOqUHH+C
 h/bA==
X-Forwarded-Encrypted: i=1;
 AL+hErEVFfKVflwiLcB+CiBVSMHti61x6f6UzCjj6ocIhWZGPja6od76qyjboF4lJe5p16g1wS/DhzLxVe4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHefwLFwCfGvv+5FsyQMW+4uOOm3AWD3NZ9uyxnKk6H2pUiSeiK
 Arc/vkh0K/zo23uXfIEV8LbsWk8WwJyesLAn+KDuQuYQF64gK019LNkN
X-Gm-Gg: AZFdTZdITQrQhxIwQ8yv881O69sTGzrxBwXX3Ptbo7qt1t4eZotrkLA7U/hCHMdx5xp
 VIWVefwmD+4dqupTE3MN/BmFzlvhpk92n0+2nQ73VaPNgOGXwvctKqXS9hQrPJPo8MUxEEXmuU2
 OMGeYNv3c+SaNYXOM0a1hM2eV2PoDwLSlOtK5Rj+EAGkxF9Lc9kNPv2mxpUc3kYQ6lmnKcnRGgt
 9hNLByGeqJeOFcD7z7GqXbkIxY13YO80fSQlQnUa4l/GKw1iVdJ4PztymMQWJTpSNJpQd/QA2XR
 ZfaB+1+Uq/vbMhzONg2/X7WsrUi59NE0Jk6qZ+xnWK/He2hET2WP6/+yuNZCCmn3mbwTbU4fVRT
 7P7xuVGm3dLEu1qCk/h5nvmK/uivFqC8hiCv3NPE6Cy90eyPE81rnSFhPx+qx+4+wvNkhWBxb7o
 CTNow7j/c8Eo2R2NbZ+iE/u8IuUE4xhL6YZHnBpGQ7bcyNsAq+4m+rACj5H+HZ4js/9Pk0kHgEn
 4Qk/bt+I6QYlPDzb1JblYzy/FLt7wY4Lngu87EEKWNGWy6smiawNjubeooSfXpYJp54RbqcwXeP
 rcH47vzQk4xTyXrmtuB53dinb4AaVvGxK201F+SP63MAz+EOwQXWvtjYKto0g4nEQmNVmcAvmuR
 jabzVVGXBZFsPZmJrzSmU7l/oomqQ41rJpzUm539h1Flwn/6jKvq/KgEsxOZ7qS/NNPFmxICAQ0
 v5oxOWRm6w0hfkVg==
X-Received: by 2002:a05:6000:1445:b0:4eb:65e7:b4b6 with SMTP id
 ffacd0b85a97d-4ec1d987fd0mr2318245f8f.44.1797501927657; 
 Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm11514839f8f.41.2026.12.17.02.05.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Date: Thu, 17 Dec 2026 13:05:23 +0300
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
Subject: Re: [PATCH v4 1/7] PCI: Report inaccessible devices during state
 restoration
Message-ID: <ayOz44xa6bs0y2mW@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-2-icheng@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217091617.24097-2-icheng@nvidia.com>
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 05:16:11PM +0800, Richard Cheng wrote:
> In pci_restore_state(), the origin assumption is that the device is
> accessible throughout restoration process and the caller doesn't know
> whether it fails or not.
> 
> A device can become inaccessible at anytime. Continu restoration can
> trigger additional errors in such case. Plus reset and state restoration
> can fail independently, they do not guarantee the success or fail of each
> other.
> 

What does this look like to the user?  This sounds like a bug fix but
there isn't a Fixes tag...

> Check config space accessibility before and after the restoration.
> Return -EIO if the check fails so the callers can decide how to handle
> restoration failure.
> 
> Signed-off-by: Richard Cheng <icheng@nvidia.com>

regards,
dan carpenter


