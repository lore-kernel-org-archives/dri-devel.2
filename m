Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72382606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7nsUH/O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCD8310EAFA;
	Thu, 17 Dec 2026 10:08:22 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC67F112ED0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:08:16 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so275071f8f.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 02:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797502095; x=1798106895; darn=lists.freedesktop.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
 b=l7nsUH/OcbDLRBAvDeiFQBXiRLH0FhHoTcuQHKdDfzgDQmdtpXCEtria2P7ChV5P7l
 Y8Ya7/D1Ws5UB3IdwrpWqijseBGS1TMwp5iKf9iRoSzuFEPeVxs1J8/+y/I8PixvYbAQ
 l8Wz/VM7UZihmRzRSCZnBNj9eG3BYoy2MH5abY1vN8HmTB/LOoZE6q/iMqbGIJVLC7dg
 whJ5y9xhyr0acOYu7nGGl27/YZ4gUfRSmMWldeelgHo4K+rXBE413YyYk2Q91pJOJVOZ
 Fy8L2Zn8y4jQ8gcwbdXejoSVCn0nJVvNjHm0WMX1K+cUE5TATrm8jJXO8ZuhZkQQm5yg
 y0vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797502095; x=1798106895;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
 b=yccxd+vi0IGVJ2nitG4lfHOzbCDh8STWdn537J99yVjUrlTmQRcG+58gNiChvUdsFB
 bhe/UZHWGnCY8PQWjzr9HXCd6ARczJltMjb0rpB5N8JSIQ93RBnmJAgdzrJ2sOCWBofQ
 fDz0//dwT/2lz+ryTwixQGhN16m+uIYimK9gqWnz9t2QLdd1hc/S09qFsEznOTlT5uLV
 WLMu/B83peNTuRaCErW0MKYH/q8qPPR6006C81+yC0FEXw/HnXqVx0LopFgh5Sc+klUX
 aYFiXzmOMVOv2AESy1Myij08TO/dp6ZLLyaXhORyRzGmHCD6I16k0/2JcB5QFBZxW9g8
 415A==
X-Forwarded-Encrypted: i=1;
 AL+hErHeJ0wDSSqlBGf/dJ3PH/9ZqhyCT6h49gob9n/2VfK0ziKzij+xLzd103/hSGmRBE/ifEg9THFfxnM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGTolVV7C6zbM7DfplGxtFBgURdtvRa5clUpEknPP7+07jOJEIV
 +RPIf1HND9ppmWeUcSXvJIm9uYHJcavy4klJx5VMAxzCEcOhy2BDk2EU
X-Gm-Gg: AZFdTZd0Jw2/eoTRWMYUM4p1Yi6IYEj9UHdWh0m+k8jEIgB0T3NjbYvSUE6WC0LwCIg
 k2LFMjOlKU1XJ+g+9EU213bM5+kKJBsOtg4T9ilFfnS2smgIf8Lf/Yc2RLQMxgTFrA4l8fHG63u
 lQ95v15QLuKvdbjQYkKTdTM8q4lsdeIv4TeEwJxivyE5yslJxEOTxQOdhxjs8GTg0hWorPzRLAA
 zzDM3rgP0FoLQVIcHk8GwDqrHNC8PHTs8sh/gJpRQPmqlOOrqnSqeeqKmsmGuB18XyIJ37TspZ1
 sFelyfO8Wl//OtbtKLLqfi6+f0C5+B4Pc8F4/52XaHhNXGqiBMJ3zEU7jzQTmX6ataMHyIwZjqV
 pbGsC10TjPiNxf8o2zvHCRYXHSHsVjWby9AG4H733K9BYJvDTUUEO7iEv8y36nHT3wcHMtM05/f
 WPkQOxUjH8YD0BaM/5bFkFhktZy0htmdLWlIpAYGH2VZ36ruJE91juZwW4mIrx/7GhaY9oDbkmn
 rJzGmEZ3vEG5f0mnYOK9EeUhq4G9WzlvW3suDVftA29eKZ9x17LNMMT67l9RtkPKMrTScU73D6K
 /OOV9CaqUsLTebuOhEFeatmyRA6RbLqsXy3VIV/JsWayi3ah9S5gAxbsG09+fct9w5kylEls5SE
 dnLJd0AT2xUqeqh3a6oYFMOr0epyZ/c0vZnDDFiSHYGzLx7tvEn+FQtECKnA5710N1iyb+5Zu1q
 pw7fEXqRT1obfJRg==
X-Received: by 2002:adf:e007:0:20b0:4a7:1428:13dd with SMTP id
 ffacd0b85a97d-4ec1ecd5f7emr1695616f8f.21.1797502094781; 
 Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecb42d4648sm254441f8f.48.2026.12.17.02.08.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Date: Thu, 17 Dec 2026 13:08:10 +0300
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
Subject: Re: [PATCH v4 2/7] PCI: Propagate state restoration failures through
 function reset
Message-ID: <ayO0ilvHXE2GxnY9@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-3-icheng@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217091617.24097-3-icheng@nvidia.com>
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
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 05:16:12PM +0800, Richard Cheng wrote:
> A successful reset does not guarantee successful state restoration.
> Currently, PCI function reset interfaces return only the reset result
> and may report success even when state restoration fails.
> 
> Return the restoration error if the reset succeeded.
> Preserve reset error even both operation fail.

It's unclear what the motivation is for this.  Is this part of an
incoming feature or does it fix a bug for users or is it just a
correctness issue that doesn't have a known effect for runtime?

I'm all in favour of correctness fixes, but the commit message
should be a bit more clear.

regards,
dan carpenter

