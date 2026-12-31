Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D802C606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 05:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlHJYNlr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 000DE10F200;
	Thu, 31 Dec 2026 05:57:15 +0000 (UTC)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com
 [74.125.82.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 654E010F200
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 05:57:09 +0000 (UTC)
Received: by mail-dy1-f179.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso14233943eec.0
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 21:57:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798696628; x=1799301428; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=uSWh/UPmUzsj0EPUGB3QhbmeFZU1tnxAmet928okpMI=;
 b=GlHJYNlrwPPgR01IvWtJJVF89YkW9uZr9gAFe3Si8/myXfQsqSyFQhEeELpbJmR5d2
 vWg0Pk0D1OBbKKNxW0e4lJrDm32KGcVeBby543V1Fi/fMm7r0sq27cklQsfQneIWF89G
 SusP9KyA4tuZPK+04obKYcwNjgRgvcOMvAosof1tyoQcHdYT8IqyHJf9vl1v0AHrk1E1
 Wy87t8+VWRZiOVvYjtD+ACedkXg3h08y3yKTUnHlZ3Eqr01gVYjt//ckhLnzSGynDOsb
 MnehiNzO9vg3GbFe0EHqxiNTTzw2hkfkCyJnO/zA7g/ivJvg2JnoYltX4azEeQn9SPVI
 H4MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798696628; x=1799301428;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uSWh/UPmUzsj0EPUGB3QhbmeFZU1tnxAmet928okpMI=;
 b=CEKID4g24dx/w5dOWnm5qw1x6Hp5KVHx3HF+us3tkAqgA1D0WhWt75FOAFl+BPIb/F
 2MtTtOYhypa6COMgnvCx3i8eV/wty5WyyDFF5CcKTOIHI4/5pcMYxjGvuskRJcozO5RH
 TvtU+hRdcoRY8vF2FNAIy9a7c7omph0XP+nLt5Pqsr1q1uo1m/e2FGo8YRpLfmLGtxQy
 yaYyl/aqgMYsxoZKjE0xFf518ue0g8jDYYeETIQ93cnldVt78yfjfPSWBCs4528kLGE6
 hfMANa6OSdop8C6IdxD+7H67GV9axX/4flJqjMl4ImO6DtLsAbBiqnJ75J79YXX8ZFpK
 UbUA==
X-Gm-Message-State: AB4q+uGnUU41FT5rIKvwcfndqvuPaT4Enb8sGRzVU9BaX5WnnOfZzsVf
 ly8r6L3fkUTvgPqXWNE8mYFshP7l1St6pmFVXgFnLd0KZOzoBtJBRpfw
X-Gm-Gg: AZFdTZcRhsehs8W/IpCQBHZGm2sRg4W9pwdZK0iL/53hRqONoJJOOQ4/GX3LPUQtTA7
 UKpXk0QqjR8jVOxLH3RBIFsoEobyOopl6lbkF8F8sUecPsASZ4cJm7PbiXoi8V//m0aXsO32Gkk
 yGDVENaDMvRqP4b7lqOVN9isDUftIwOZcozlJXF21xA2ma/iGPYklpdkLqnTxHmbBqRCXQFG2fJ
 rZgZFbgGz43aeigz4lge8A+VPwg52m8ps5n/UhhT81+Q5TIP40EGY8iB4ignRYdmg2kfe0qQeWu
 NjphS7yxfG+c0aFp7s90VRQgb5osGjdh4tsmgWmXCh2GN/8Watocwfq8g7YaJz0nJTRm4j3vdXh
 xrfmqKu/CgicKiK+TyMRQKdJVE0FGzzeJ7S/LWG+HEY+XLU4DDnAEy+gZzYR7ILRD3N8mRGjIHy
 x2UhAHqVEcHNFYPWjHh/JteNWmdywgKaxsjhnK1++OG6uGS8REHMo+WqAIudlAq8tUNfdARtuhY
 RKx94KOEHK1TxrElmw4NHsAu5SMZopKq78/Z21VWceGUxSC0ca+xCjFaxjihE0/zwCPjcx2uZ48
 +EX98lyItCaeCQO9GJ1e+30w6XKgYMwxT33D77eJPx2oK8u1wJiiatcHmtPezg0JqjXDQs5o5Sx
 z9mHbZiC5N491mmDq9MjyQTuPvh7/
X-Received: by 2002:a05:7301:4181:b0:38a:3d57:ad5 with SMTP id
 5a478bee46e88-38b2785b111mr44700467eec.11.1798696628531; 
 Wed, 30 Dec 2026 21:57:08 -0800 (PST)
Received: from ?IPV6:2600:8800:1aa1:b100:4170:27d3:67b4:3067?
 ([2600:8800:1aa1:b100:4170:27d3:67b4:3067])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d047cd103sm89406646eec.0.2026.12.30.21.57.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 21:57:08 -0800 (PST)
Message-ID: <44e09d15-935e-484d-a18b-75be549b0012@gmail.com>
Date: Wed, 30 Dec 2026 22:57:07 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] drm/vkms: Keep composition enabled for concurrent users
To: Aditya Tipre <tipreaditya@gmail.com>, louis.chauvet@bootlin.com
Cc: dri-devel@lists.freedesktop.org, oaroraetimis@gmail.com,
 hamohammed.sa@gmail.com, simona@ffwll.ch, melissa.srw@gmail.com,
 corbet@lwn.net, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261229163921.55589-1-tipreaditya@gmail.com>
Content-Language: en-US
From: Sidharth Saha <ssaha2000@gmail.com>
In-Reply-To: <20261229163921.55589-1-tipreaditya@gmail.com>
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/2026 9:39 AM, Aditya Tipre wrote: 
> Writeback alone can trigger the same bug. DRM signals a job's fence
> before scheduling cleanup. Even if userspace waits for that fence,
> the next job can enable composition before the first job's cleanup
> disables it. Userspace can then time out waiting for the second fence.
Hi Aditya,

I tested v4 on drm-misc-next faad4f9ccddb with the same IGT runs as for
v3, against an unpatched build from the same base:

- writeback-fb-id,writeback-check-output on a fresh load: stock fails
  3/3 and stays broken until reload; v4 passes 3/3.
- full kms_writeback, 3 runs: stock fails writeback-check-output every
  time; v4 passes all 4 subtests (the 2 XRGB2101010 ones skip).
- CRC capture still works after writeback, and vkms unloads cleanly.

Tested-by: Sidharth Saha <ssaha2000@gmail.com>

Thanks,
Sidharth
