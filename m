Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 584CD606A323
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNPYKvGO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1B2110E9AA;
	Thu, 17 Dec 2026 15:02:09 +0000 (UTC)
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C29C10E9AA
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 15:01:59 +0000 (UTC)
Received: by mail-oo2-f5.google.com with SMTP id
 006d021491bc7-71e107c5b58so268261eaf.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 07:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797519719; x=1798124519; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ZEKbvDL297CdR480/mRWw4VW5wWfVeK3XKj5jIfbPJI=;
 b=FNPYKvGOTNeDGyQx+41iSxm80fFJKQTeK9CnIHerb7dH5DQbMo42KlezyxaDglb9dB
 jA+vhVpd8OnyCF5kdxDBo2Jv48KEDLbEQkNsRjy1+ibArnle+0tBu/PaeUZaPUlCeqsT
 4nHlMesJXlv3V+RDiV+PpQ3ZWbbK4zmbMzhcTpQNi0bJr1FREKYWvHgk9FbZECfz6ieh
 FLriPo5JScgLzCHw3i7rBVKUNzAHZNN2x5QwNJdT+V6OYw68qHCya2RMdALO+7yuVHaE
 8Ra8cUpcWpMWTHFqawH+daB3zuMH3MuqOMRCwOfUys1T2g/s8XPG8eFICQ4AKzhN7u6p
 QkiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797519719; x=1798124519;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZEKbvDL297CdR480/mRWw4VW5wWfVeK3XKj5jIfbPJI=;
 b=RFC+RN9o/a6USS56axfCs5zNKGoX4zMKlzHjWji6rt62E3vYg/jUGr6Pl7ggS3ZuEk
 FlrYT34RwXDDBgBwdSuPMPErlJMD/TxZrr0cCxQs9NE6XP+ITzfjCLZFZpyb+F35Fis3
 ZRuD5c9ATlbJgbpI0ffcEqpbXCp7jZt1LyVwiqXOLStGJeUgCfVQg+SLifikLUaX0+JI
 wXV5DRIiHZvFS8naz0AAPxIY2E81QxCfrkpfrL0wV9KCZ19MbVHX4tRIsaxUt0NN2HTc
 AKGpCbBeyev+WkZAl9jdxO0xhHvuxhXxJ+ESZXohR3pW3bWBs3upIczK2fM2xV/K/iN6
 J/Fg==
X-Forwarded-Encrypted: i=1;
 AL+hErHbWibU/HbG01rGWPgWTWyoKd4Y8Jw/e8eWSjjVtGFFbSDH9YNYt5Bx/c6bczoGsFJcZeTq5VrIcOo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEkNkgM9NwYfU2AeVht0nmYm5qvpsuYI6gFMrII1uGnY46HoGVx
 JAXbYhWqUmEONzoZuUDQ7uxP+pm4IXaJUWHmn+FhtKW/DDEYxes6EDs9Ufy5+ODBmuQ=
X-Gm-Gg: AZFdTZc4Y8dN0KZ4k/EtNvfpXcnXmGXv8EkxE1aF1+leEi+OBfwv12hbSDpLGidtK9Z
 /R7/LhXKPCWxEDF3kh5ihHnFaC+Kgo1PKXs73v4TBCo6+KofkA0x6BBRLGmpj/HwbPdAb8GVeIT
 /Ej3On3y3/S9iDP0JEasSL93m5Xy6nMIme5i6ynfVwsKRnofjnDwDWFK582X799zOXDTEaZkOQO
 CR7gmq4RECOWO2hz6Zsj9vXMY07jNJDTB+SNTMb4P3K+Chh3SUyFohDSC+vY3I6OeeicFDHgblm
 uyVER/872cezUQYDozXkbB/kJRtUi/6hUjxjmllCClRDiHBMyvVj+cEAnY9N81x8LUOpmsBKCQf
 92LiDzwsx/wy7tuGxVupifSSwa81J6yhMEBktRDs67ASZ8SKC93TMqDk96WMpANZA8LdilCuCau
 b9C4XWtkYTZZ7aMAEVEX0UBKGf12mEcUGW+3EKRRSl5tLNDEmMc94GDWn8j7d4MpmTPFBaGSWRX
 9kf5oek3tUG74oAVU5JFAuz1R8DeYEEUKDCdKELYLBwFQcJgnov88ahMgo0oUn4LcLVIfGDFNLT
 D+l9ONlGZn4Rx5Q+vI0rIFt5ewIdW8zv6cEllSi3W4dCRgoix6o3UhpIvDHAkJZelp0=
X-Received: by 2002:a05:6820:151c:b0:728:b3fe:18e8 with SMTP id
 006d021491bc7-728b3fe1af6mr219238eaf.69.1797519718682; 
 Thu, 17 Dec 2026 07:01:58 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::591a? ([2600:8804:5716:d800::591a])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71e01122e7bsm7223450eaf.7.2026.12.17.07.01.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 07:01:56 -0800 (PST)
Message-ID: <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
Date: Thu, 17 Dec 2026 09:01:55 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime
 resume
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
 <sashiko-outbox-274606@kernel.org>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <sashiko-outbox-274606@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both are valid, thanks. v2 will hold a runtime PM reference until the 
work item has run, flush it in pcie_pme_suspend(), and only clear 
port->pme_poll if the port’s own PME Status was set.


Best Regards,
Ryan Brue

