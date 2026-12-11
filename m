Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A10606A335
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GtskDWHv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D61C10E354;
	Fri, 11 Dec 2026 02:23:51 +0000 (UTC)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com
 [74.125.82.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A10110E354
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 02:23:45 +0000 (UTC)
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-386c336eab8so197049eec.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796955824; x=1797560624; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YSCuhzVYMWQWwSIy5c/ravX3kO+pQZLq6upYcEjKuQQ=;
 b=GtskDWHv6g0b+ymU6gZZsTXJ5Ew0h2anfnOl5wPQAhOHAbeLJzauu/WVbm7exxxJDk
 SAoWo6h7e+QwaBWUoEnxl9rV0Ibj1sR5HDVda7mvjaVECraeFStrJNUwDcRL9n8e8NU6
 Z45M3JOWtFV1aX+GDKSTTtpQY7iCw3LyI7RX8j6LVZSF6MiMKWGEcmNXZ2k9l9SMpVaS
 aRbQnGASMhkTlBijjL+XtQ5dv4VjKLZy6vG09i6nOMcu/qqVHNlhuU9AGcuPwPZBEbY+
 zAgSc5Z//sG5QBJJ0deTTS0v7JW8N26InLUDiWJP9QPUCJpeR+4updjz6oCQq0XpSBR6
 WBag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796955824; x=1797560624;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YSCuhzVYMWQWwSIy5c/ravX3kO+pQZLq6upYcEjKuQQ=;
 b=JsCkADvpKFUrRPwHcDCnQxTx6XOV6opW8HmNzolmECwUZ55/witGVk0mY6P5AH2sX1
 pDOsz12FLbrILRIawp1dWIx+hvbULP82cCRNQl47ALm+Hadfinb3b9EWlQXKiBNGQDG/
 3b3HaksrWdSiQj/rtU4hKLBZHd/V9n+d69MZdjI3UsX0mw7hxP/X/pqoF2woSSi8a5Bg
 gBaSrlr3u5OB/SSSv7aJevqL4cjx0iK8QooMJZVbMrEc6zYCN31FS0Du8rYtN8NK/mix
 vJS7PJWnu3UMwUeUCbBmqzKhTj2QmHhr6UtJ1CnfLI1azLCkahCBKgc7Zz7O4ESA4BpE
 sInA==
X-Gm-Message-State: AB4q+uE8i1ZGE8sL+hzcD1Nt9QYC8IxNGf3ITE3kOVD3YwrDMjG8m+KA
 5LSbQaokCbn9OB5MIFUnMMtLOo1ywZJ52wHIegk8Uh7ctdGQRfz1RSVmXN3/PUGU
X-Gm-Gg: AZFdTZdK5qFqz5qhTWSVlHWC5KCUfEb6kTmq4DYjw1SXZ6wcGQ5bI1JfzH4oYAn5K/x
 4DyzMt17Yr5XJhnPkzs2fUiEZ6SOnDyZ7VXJF9iXt7hTD+qHt8RGgY6zsyKAIYYE1nMu6RkzKAl
 b0ZPerokE3DNxYmzisF67qCuvMCYJE39QCmhOZbzWsdnZt1/j/v/Y71+8JAh0RMUVvel9SL0KgY
 yW/EaFvaspTeAKb0+5mGU7/tDEzWyEKCARY7WMO840ZYUCNB7E/BZ7rCjwcZxG0bhxsDQcAh8jZ
 /doPUN2WUGsl3yWHIcJVOdkTgih0L4HNtcTGqF42k1pLBuQl+XDhkK9W0bcFPt4m/nVM8qOOuNN
 wDTDz2+ITEHTSW1T/Xo/RCaYM8WJGl/UIdi9enkMZV9S2jZlqvl7KWrzSZdakFiufWEDUUYgS5j
 8NZWRmtyKHOq2/IGs00l1rlJT9Euy55skDNQ4slRUiu7ss/8/6JuzckBqgP8b2IOnocHnN7z1S0
 jCrkfYms0JuCO8AfbskpySX1WMzbrZ6udrMFHyQaQ/YPulCWA69UL7zVUHNm4mPIqdeZq9cmS8G
 vpB8MB5reNVA0Bau9mW2cz1ibq6kq++XsHvMFjq4thf7qtQCtxx8V746BDGNd9QWSC9EAOY2m3t
 TPj93usw+0TKvlDNnQmtqiS3svqXQqf4MOU62MB4fIP2lE5OVPg==
X-Received: by 2002:a05:693c:20c8:10b0:386:a416:6c91 with SMTP id
 5a478bee46e88-389e7ae54f7mr172174eec.20.1796955824404; 
 Thu, 10 Dec 2026 18:23:44 -0800 (PST)
Received: from localhost ([2405:201:c01e:618d:9f9e:c307:1b71:25b])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389e77968e2sm653292eec.16.2026.12.10.18.23.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 18:23:43 -0800 (PST)
From: Karthik Sarvan <karthiks1mail@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: tzimmermann@suse.de, louis.chauvet@bootlin.com, melissa.srw@gmail.com,
 simona@ffwll.ch, oaroraetimis@gmail.com,
 Karthik Sarvan <karthiks1mail@gmail.com>
Subject: Re: [PATCH v2] drm/vkms: Set preferred_depth to 24 for XRGB8888
 default
Date: Fri, 11 Dec 2026 07:53:25 +0530
Message-ID: <20261211022325.41126-1-karthiks1mail@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261107090238.18181-1-karthiks1mail@gmail.com>
References: <20261107090238.18181-1-karthiks1mail@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Louis, Thomas,

Just a gentle ping on this patch. Any update?

Thanks,
Karthik Sarvan
